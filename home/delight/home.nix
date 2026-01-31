{
  config,
  pkgs,
  lib,
  inputs,
  ...
}:

{
  home.username = "delthea";
  home.homeDirectory = "/home/delthea";
  home.stateVersion = "24.11";

  imports = [
    ../../modules/user/common/shell.nix
    ../../modules/user/common/tmux.nix
    ../../modules/user/common/ghostty.nix
    ../../modules/user/common/i3.nix
    ../../modules/user/delight/clitools.nix
    ../../modules/user/delight/dev-langs.nix
    ../../modules/user/delight/nvim/nvim.nix
    ../../modules/user/delight/packages.nix
  ];

  programs.home-manager.enable = true;
}
