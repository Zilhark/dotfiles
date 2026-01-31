# home/delthea/home.nix
{ config, pkgs, ... }:

{
  home.packages = with pkgs; [
    ghostty
    nvim
  ];

  home.sessionVariables = {
    EDITOR = "nvim";
    TERMINAL = "ghostty";
    BROWSER = "librewolf";
  };
}
