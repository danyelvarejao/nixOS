{ pkgs, ... }:
{
  programs.localsend.enable = true;

  # Network diagnostics (traceroute + ping TUI). Installs `trip` with
  # cap_net_raw, so it runs without sudo.
  programs.trippy.enable = true;

  # Preview files in Nautilus with the space bar.
  services.gnome.sushi.enable = true;

  environment.systemPackages = with pkgs; [
    # Files and viewers
    evince # pdf viewer
    feh
    ffmpegthumbnailer # video thumbnails in Nautilus
    gthumb
    nautilus
    qimgv # image viewer

    # Media
    gimp
    kdePackages.kdenlive
    losslesscut-bin
    playerctl
    spotify
    vlc

    # Office
    libreoffice

    # Communication and notes
    bitwarden-cli
    bitwarden-desktop
    discord
    obsidian

    # Windows programs
    freerdp
    libsecret # secret-tool, to read and store passwords in the keyring
    wineWow64Packages.stable
  ];
}
