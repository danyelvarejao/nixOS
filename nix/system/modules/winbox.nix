# WinBox 4 (native Linux build) to manage MikroTik routers.
{ pkgs, ... }:
{
  programs.winbox = {
    enable = true;
    package = pkgs.winbox4;
    # UDP 5678 (MNDP), so WinBox finds routers in the Neighbors tab.
    openFirewall = true;
  };
}
