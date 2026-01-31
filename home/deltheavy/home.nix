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
    ../../modules/user/deltheavy/clitools.nix
    ../../modules/user/deltheavy/dev-langs.nix
    ../../modules/user/deltheavy/nvim/nvim.nix
    ../../modules/user/deltheavy/packages.nix
  ];

  programs.home-manager.enable = true;
}
