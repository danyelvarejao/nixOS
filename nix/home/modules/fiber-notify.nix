# Desktop notification and a log line for each fiber switch on the home router (MikroTik hEX).
# The hEX sends its "FAILOVER: ..." log lines (netwatch, topic script) by syslog to UDP 5514 on
# this PC. The firewall rule that lets them in is in nix/system/desktop.
# Log: ~/.local/state/fiber-failover.log
{ pkgs, ... }:
let
  port = 5514;
  # socat runs this once per datagram, with the syslog line on stdin.
  handler = pkgs.writeShellScript "fiber-failover-handler" ''
    line=$(${pkgs.coreutils}/bin/cat)
    case $line in
      *FAILOVER:*) ;;
      *) exit 0 ;;
    esac
    # The hEX writes "fibra A caiu, trafego indo para a fibra B" or "fibra A voltou".
    msg=''${line#*FAILOVER: }
    # Provider names stay out of Git, in ~/.config/fiber-notify.conf:
    #   FIBER_A_NAME="Provider A"
    #   FIBER_B_NAME="Provider B"
    FIBER_A_NAME=""
    FIBER_B_NAME=""
    conf=''${XDG_CONFIG_HOME:-$HOME/.config}/fiber-notify.conf
    if [ -r "$conf" ]; then
      . "$conf"
    fi
    name() {
      case $1 in
        A) n=$FIBER_A_NAME ;;
        B) n=$FIBER_B_NAME ;;
        *) n="" ;;
      esac
      if [ -n "$n" ]; then
        echo "$1 ($n)"
      else
        echo "$1"
      fi
    }
    from=''${msg#fibra }
    from=''${from%% *}
    case $msg in
      "fibra "?" caiu"*)
        to=''${msg##* fibra }
        title="Fibra $(name "$from") caiu"
        body="Tráfego indo para a fibra $(name "$to")"
        urgency=critical
        ;;
      "fibra "?" voltou"*)
        title="Fibra $(name "$from") voltou"
        body="Tráfego voltando para a fibra $(name "$from")"
        urgency=normal
        ;;
      *)
        title="Troca de fibra"
        body=$msg
        urgency=normal
        ;;
    esac
    state=''${XDG_STATE_HOME:-$HOME/.local/state}
    ${pkgs.coreutils}/bin/mkdir -p "$state"
    printf '%s %s: %s\n' "$(${pkgs.coreutils}/bin/date '+%F %T')" "$title" "$body" >> "$state/fiber-failover.log"
    ${pkgs.libnotify}/bin/notify-send -a hEX -u "$urgency" -i network-wired "$title" "$body"
  '';
in
{
  systemd.user.services.fiber-failover-notify = {
    Unit = {
      Description = "Notify fiber switches reported by the hEX router";
      After = [ "graphical-session.target" ];
      PartOf = [ "graphical-session.target" ];
    };
    Service = {
      ExecStart = "${pkgs.socat}/bin/socat -u UDP-RECVFROM:${toString port},fork EXEC:${handler}";
      Restart = "always";
      RestartSec = 5;
    };
    Install.WantedBy = [ "graphical-session.target" ];
  };
}
