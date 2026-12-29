{ ... }:
{
  boot = {
    loader = {
      systemd-boot = {
        enable = true;
        configurationLimit = 10;
      };
      efi.canTouchEfiVariables = true;
      timeout = 1;
    };
    kernel.sysctl = {
      "fs.inotify.max_user_watches" = "1048576";
      "vm.dirty_writeback_centisecs" = "2500";
      "vm.swappiness" = "30";
    };
    kernelParams = [ "nmi_watchdog=0" ];
    tmp.cleanOnBoot = true;
  };
}
