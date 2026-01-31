{
  config,
  lib,
  pkgs,
  ...
}:

{
  options.my.system.containerd.enable = lib.mkEnableOption "Enable containerd + nerdctl support";

  config = lib.mkIf config.my.system.containerd.enable {

    virtualisation.containerd.enable = true;

    environment.systemPackages = with pkgs; [
      nerdctl
      nerdctl-compose
      containerd
      cni-plugins
      buildkit
      buildkit-cli
    ];

    # Only keep what is truly needed
    boot.kernelModules = [ "overlay" ];
    boot.kernel.sysctl."net.ipv4.ip_forward" = 1;
  };
}
