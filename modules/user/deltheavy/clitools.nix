{ pkgs, ... }:
{
  home.packages = with pkgs; [
    # File & system
    ripgrep
    fd
    eza
    bat
    htop
    procs
    just
    gh
    git-absorb
    delta
    pre-commit
    sd
    hyperfine
    duf
    file
    lsof
    lnav
    pv
    openssl
    sops
    age # if you use secrets

    httpie
    nmap
    iperf3

    # Dev helpers
    shellcheck
    shfmt
    stylua
    lua-language-server
    cmake
    pkg-config

    # GPU / sys info (optional)
    fastfetch
    pciutils
    usbutils
    lshw
    #nvtopPackages.nvidia # if NVIDIA present; harmless if not installed
  ];
}
