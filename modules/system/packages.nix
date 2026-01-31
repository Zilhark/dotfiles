# modules/common/packages.nix
{
  config,
  pkgs,
  lib,
  ...
}:

{
  environment.systemPackages = with pkgs; [
    git
    fzf
    wget
    tmux
    tree
    xclip
    unzip
    zip
    xz
    curl
    mtr
    traceroute
    dig
    usbutils
    # nvtopPackages.nvidia
  ];
}
