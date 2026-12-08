{ pkgs, vars, ... }:
{
  virtualisation.docker = {
    enable = true;
    daemon.settings.ip = "127.0.0.1";
  };

  users.users.${vars.user}.extraGroups = [ "docker" ];

  environment.systemPackages = with pkgs; [ lazydocker ];
}
