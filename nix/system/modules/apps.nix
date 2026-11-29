# Desktop applications and games.
{ ... }:
{
  imports = [
    ./packages.nix
    ./steam.nix
    ./winbox.nix
  ];
}
