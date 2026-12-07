# desktop is my main PC; hardware.nix is generated during installation
{
  config,
  inputs,
  lib,
  ...
}:
{
  imports = [
    ./hardware.nix
    (import ../modules/disk.nix {
      # The 1 TB WD_BLACK drive. disko erases it on install.
      device = "/dev/disk/by-id/nvme-WD_BLACK_SN850X_1000GB_233232801744";
      swapSize = "32G";
    })
    inputs.nixos-hardware.nixosModules.common-cpu-amd-pstate
    inputs.nixos-hardware.nixosModules.common-pc-ssd
    ../modules/nvidia.nix
    ../modules/common.nix
    ../modules/secureboot.nix
    ../modules/development.nix
    ../modules/apps.nix
    ../modules/razer.nix
    ../modules/dev-sites
  ];

  networking.hostName = "desktop";

  # CPU microcode and device firmware from linux-firmware.
  hardware.enableRedistributableFirmware = true;

  # Firmware updates for the SSD, peripherals and motherboard: fwupdmgr update
  services.fwupd.enable = true;

  # Keep USB audio and input devices awake.
  boot.kernelParams = [ "usbcore.autosuspend=-1" ];

  # Keep the onboard Intel I225-V out of ASPM L1; it can drop its PCIe link there.
  services.udev.extraRules = ''
    ACTION=="add", SUBSYSTEM=="pci", ATTR{vendor}=="0x8086", ATTR{device}=="0x15f3", ATTR{link/l1_aspm}="0"
  '';

  # The hEX router sends its fiber-failover log lines here by syslog; nix/home/modules/fiber-notify.nix
  # turns them into notifications.
  networking.firewall.extraInputRules = ''
    ip saddr 192.168.0.1 udp dport 5514 accept
  '';

  networking.networkmanager.ensureProfiles.profiles.wired = {
    connection = {
      id = "wired";
      type = "ethernet";
      interface-name = "eno1";
      autoconnect = true;
    };
    ipv4 = {
      method = "manual";
      address1 = "192.168.0.14/24,192.168.0.1";
      dns = lib.concatMapStrings (server: "${server};") config.networking.nameservers;
    };
    ipv6.method = "auto";
  };

  stylix.fonts.sizes = lib.mkForce {
    applications = 11;
    desktop = 11;
    popups = 11;
    terminal = 11;
  };

  # Set this to the NixOS release used on installation day, then never change it.
  # https://wiki.nixos.org/wiki/FAQ/When_do_I_update_stateVersion
  system.stateVersion = "26.05";
}
