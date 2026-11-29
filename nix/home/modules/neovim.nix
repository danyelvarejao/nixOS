# The nvim/ directory is symlinked into ~/.config/nvim so LazyVim stays editable.
{
  pkgs,
  config,
  lib,
  ...
}:
{
  programs.neovim = {
    enable = true;
    defaultEditor = true;
    # On nvim's PATH only: Treesitter compiles its parsers with cc.
    extraPackages = [ pkgs.gcc ];
  };

  # The init.lua comes from nvim/, linked below.
  xdg.configFile."nvim/init.lua".enable = lib.mkForce false;

  programs.neovide = {
    enable = true;
    settings = {
      tabs = false;
      fork = true;
      startup-message-capture = false; # for nvim noice
      font = {
        normal = [ config.stylix.fonts.monospace.name ];
        size = config.stylix.fonts.sizes.terminal; # Match the terminal.
      };
    };
  };

  home.packages = with pkgs; [
    gopls
    gotools # goimports
    lua-language-server
    luarocks
    marksman # Markdown
    oxfmt
    oxlint
    pyright
    ruff
    shfmt
    stylelint
    stylelint-lsp
    stylua
    taplo # TOML
    tree-sitter
    typescript-language-server
    vscode-langservers-extracted
    yaml-language-server
  ];

  xdg.configFile."nvim".source = config.lib.file.mkOutOfStoreSymlink "${config.custom.dotfiles}/nvim";

  # Portuguese spell file for spelllang=pt_br (see nvim/lua/config/options.lua).
  # Neovim can't fetch it on its own because LazyVim disables netrw.
  xdg.dataFile."nvim/site/spell/pt.utf-8.spl".source = pkgs.fetchurl {
    url = "https://ftp.nluug.nl/pub/vim/runtime/spell/pt.utf-8.spl";
    hash = "sha256-Pl/BALaVG3g8+zOGraQ8s5g5VT4E+qQVr1z1vV1qtjs=";
  };

  stylix.targets.neovim.enable = false;
  stylix.targets.neovide.enable = false;
}
