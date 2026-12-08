{ pkgs, ... }:
{
  environment.systemPackages = with pkgs; [ networkmanagerapplet ];

  networking = {
    firewall.enable = true;
    nftables.enable = true;
    networkmanager.enable = true;
    useDHCP = false;
    dhcpcd.enable = false;
  };
}
