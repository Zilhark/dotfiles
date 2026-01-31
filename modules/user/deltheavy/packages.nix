# home/delthea/home.nix
{ config, pkgs, ... }:

{
  home.packages = with pkgs; [
    ghostty
    dunst
    playerctl
    joplin-desktop
    #  ardour
    #  furnace
    #  darktable
  ];

  home.sessionVariables = {
    EDITOR = "nvim";
    TERMINAL = "ghostty";
    BROWSER = "librewolf";
  };
}
