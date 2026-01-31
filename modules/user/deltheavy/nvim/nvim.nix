# ~/nixos-config/modules/user/nvim.nix
{
  config,
  pkgs,
  lib,
  ...
}:

{
  home.packages = with pkgs; [
    luarocks
    luaPackages.luacheck
    bash-language-server
    pyright
    ruff
    python3Packages.flake8
    clang-tools
    shellcheck
    harper
    lua-language-server
    nil
    gopls
    nixd
    nixfmt-rfc-style
    statix
    nodejs
    fd
    prettierd
    shfmt
    stylua
    neovim-qt
    vimPlugins.render-markdown-nvim
  ];

  programs.neovim = {
    enable = true;
    defaultEditor = true;
    viAlias = true;
    vimAlias = true;

    plugins = with pkgs.vimPlugins; [
      plenary-nvim
      nvim-lspconfig
      nvim-treesitter.withAllGrammars
      nvim-cmp
      cmp-nvim-lsp
      cmp-buffer
      cmp-path
      cmp-cmdline
      cmp_luasnip
    ];

    #extraConfig = ''
    #  lua require("init")
    #'';
  };
  home.file.".config/nvim".source = ./.;
  home.file.".config/nvim".recursive = true;

  #home.file = lib.mkMerge [
  #    { ".config/nvim/init.lua".source = ./init.lua; }
  #  nvimFiles
  #];
}
