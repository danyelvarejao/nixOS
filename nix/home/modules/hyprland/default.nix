{ lib, vars, ... }:
{
  imports = [
    ./keybinds.nix
    ./look.nix
    ./rules.nix
  ];

  services.hyprpolkitagent.enable = true;

  # Night light, toggled only by hand with the `nightlight` script. It starts on
  # at the script's on temperature. No profiles on purpose: hyprsunset re-applies
  # a profile every day at its time, which would undo a manual toggle.
  services.hyprsunset = {
    enable = true;
    extraArgs = [
      "--temperature"
      "4000"
    ];
  };

  wayland.windowManager.hyprland = {
    enable = true;
    systemd.enable = false; # https://wiki.nixos.org/wiki/Hyprland
    configType = "lua"; # Hyprland 0.57 only loads hyprland.lua
    settings = {
      config = {
        input = {
          kb_layout = vars.keyboard.layout;
          kb_variant = vars.keyboard.variant;
          repeat_rate = 50;
          repeat_delay = 150;
          sensitivity = 0;
          accel_profile = "flat";
          follow_mouse = 1;
          touchpad = {
            natural_scroll = true;
            clickfinger_behavior = true;
            scroll_factor = 0.4;
            disable_while_typing = false;
            drag_3fg = 1;
          };
        };

        cursor.no_warps = true;

        # New windows always open to the right or below.
        dwindle = {
          force_split = 2;
          preserve_split = true;
        };

        xwayland.force_zero_scaling = true;

        misc = {
          disable_splash_rendering = true;
        };

        ecosystem = {
          no_update_news = true;
          no_donation_nag = true;
        };
      };

      monitor = lib.mkDefault [
        {
          output = "";
          mode = "preferred";
          position = "auto";
          scale = 1;
        }
      ];
    };
  };
}
