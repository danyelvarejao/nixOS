{ pkgs, vars, ... }:
{
  programs.wireshark = {
    enable = true;
    package = pkgs.wireshark;
  };

  users.users.${vars.user}.extraGroups = [ "wireshark" ];
}
