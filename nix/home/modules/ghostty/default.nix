{ config, ... }:
let
  shaders = "${config.xdg.configHome}/ghostty/shaders";
in
{
  home.sessionVariables.TERMINAL = "ghostty";

  # Linked out of the store so shader tweaks only need a config reload.
  xdg.configFile."ghostty/shaders".source =
    config.lib.file.mkOutOfStoreSymlink "${config.custom.dotfiles}/nix/home/modules/ghostty/shaders";

  programs.ghostty = {
    enable = true;
    enableZshIntegration = true;
    settings = {
      window-theme = "ghostty";
      window-padding-x = 7;
      window-padding-y = 9;
      confirm-close-surface = false;
      resize-overlay = "never";
      gtk-toolbar-style = "flat";

      working-directory = "home";
      window-inherit-working-directory = false;

      cursor-style = "block";
      cursor-style-blink = false;
      shell-integration-features = "no-cursor,ssh-env";

      # Neovide-like faded trail, plus a ripple when the cursor shape changes.
      custom-shader = [
        "${shaders}/cursor_warp.glsl"
        "${shaders}/ripple_cursor.glsl"
      ];

      keybind = [
        "shift+insert=paste_from_clipboard"
        "control+insert=copy_to_clipboard"
        "control+t=new_tab"
        "control+w=close_tab:this"
        "shift+enter=csi:13;2u"
        "alt+shift+enter=csi:13;4u"
        "super+control+shift+alt+arrow_down=resize_split:down,100"
        "super+control+shift+alt+arrow_up=resize_split:up,100"
        "super+control+shift+alt+arrow_left=resize_split:left,100"
        "super+control+shift+alt+arrow_right=resize_split:right,100"
      ];

      mouse-scroll-multiplier = "precision:1,discrete:3";
      async-backend = "epoll";
    };
  };
}
