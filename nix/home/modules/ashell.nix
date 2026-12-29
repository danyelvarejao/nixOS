{
  lib,
  vars,
  ...
}:
{
  stylix.targets.ashell.enable = true;

  programs.ashell = {
    enable = true;
    systemd.enable = true;
    settings = {
      region = vars.region; # Dates only; the rest of the bar stays in English.
      position = "Bottom";
      appearance = {
        scale_factor = 1.1;
        opacity = lib.mkForce {
          default = 0.1;
          menu = 0.9;
        };
        menu.backdrop = 0.2;
      };
      notifications = {
        format = "%d/%m %H:%M";
        show_timestamps = true;
        show_bodies = false;
        grouped = true;
        toast = true;
        position = "top_right";
        toast_timeout = 4000;
        toast_limit = 5;
        toast_max_height = 150;
        blocklist = [ ];
      };
      settings = {
        remove_airplane_btn = true;
        audio_sinks_more_cmd = "pavucontrol -t 3";
        audio_sources_more_cmd = "pavucontrol -t 4";
        indicators = [
          "PowerProfile"
          "Audio"
          "Network"
          "Battery"
        ];
      };
      system_info.indicators = [
        "Cpu"
        "Memory"
        "Temperature"
        { Disk = "/"; }
        { Disk = "/data"; }
      ];
      tempo = {
        clock_format = "%A %d/%m/%Y %H:%M:%S";
        timezones = [
          vars.timeZone
          "UTC"
        ];
        weather_location.City = "Recife";
        wind_speed_unit = "Kmh";
      };
      # Click toggles the night light; the icon follows the state `--listen` reports.
      CustomModule = [
        {
          name = "NightLight";
          icon = "󰖙";
          icons."^on$" = "󰖔";
          command = "nightlight";
          listen_cmd = "nightlight --listen";
        }
      ];
      modules = {
        left = [
          "Workspaces"
          "MediaPlayer"
        ];
        center = [
          "WindowTitle"
        ];
        right = [
          "SystemInfo"
          [
            "Tempo"
            "Tray"
            "Privacy"
            "NightLight"
            "Settings"
            "Notifications"
          ]
        ];
      };
    };
  };
}
