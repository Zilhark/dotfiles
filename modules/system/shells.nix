{ config, lib, pkgs, ... }:
{
  environment.shells = with pkgs; [
    zsh
  ];

  users.defaultUserShell = pkgs.zsh;

  # If you want to set root's shell, do:
  # users.users.root.shell = pkgs.zsh;

  # If you want system-level programs.zsh settings (not via Home Manager)
  programs.zsh.enable = true;
}
