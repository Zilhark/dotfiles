{ pkgs, ... }:

{
  home.packages = [ pkgs.ghostty ];

  # Track the config file directly in your repo:
  home.file.".config/ghostty/config".source = ../../../configs/ghostty/config;

  # Optional: extra theme files, if you split them
  # home.file.".config/ghostty/themes/nord.conf".source = ../../configs/ghostty/themes/nord.conf;
}
