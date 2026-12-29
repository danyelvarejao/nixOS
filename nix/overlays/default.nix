{ inputs, ... }:
{
  # Custom packages from the 'pkgs' directory.
  additions =
    final: _prev:
    import ../pkgs {
      inherit inputs;
      inherit (final) pkgs;
    };

  stable-packages = final: _prev: {
    stable = import inputs.nixpkgs-stable {
      inherit (final.stdenv.hostPlatform) system;
      config.allowUnfree = true;
    };
  };

  # Version overrides and patches for packages from nixpkgs.
  modifications = _final: prev: {
    # devenv builds its Nix 2.35 fork on nixComponents_git, which moved on to Nix 2.37 and
    # libgit2 2.0. Same change as nixpkgs commit 8ce2e123 ("devenv: fix build").
    # Remove once nixos-unstable includes that commit.
    devenv = prev.devenv.override {
      nixVersions = prev.nixVersions // {
        nixComponents_git = prev.nixVersions.nixComponents_2_35;
      };
    };
  };
}
