# Trippy settings. The `trip` binary itself comes from the system module
# (programs.trippy), which grants it cap_net_raw, so no package here.
{ pkgs, ... }:
{
  programs.trippy = {
    enable = true;
    package = null;
    settings.tui = {
      # Free DB-IP City Lite database (MaxMind-compatible), for hop
      # locations and the world map (`m` in the TUI).
      geoip-mmdb-file = pkgs.dbip-city-lite.mmdb;
      tui-geoip-mode = "short";
    };
  };
}
