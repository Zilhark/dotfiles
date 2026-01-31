{ pkgs, ... }:
{
  home.packages = with pkgs; [
    # File & system
    unzip
    zip
    fzf
    htop
    tree
    curl
    wget
    dig # from dnsutils
  ];
}
