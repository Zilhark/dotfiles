{
  config,
  pkgs,
  lib,
  ...
}:
{
  programs.zsh.enable = true;
  users.users.delthea = {
    isNormalUser = true;
    extraGroups = [
      "wheel"
      "networkmanager"
      "audio"
      "video"
      "plugdev"
      "adbusers"
      "docker"
    ];
    home = "/home/delthea";
    shell = pkgs.zsh;
    # etc.
  };
  users.defaultUserShell = pkgs.zsh;

  # If you want a second user, define them here too.
}
