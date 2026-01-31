{
  config,
  lib,
  pkgs,
  ...
}:

{
  #### Enable containerd (used by oci-containers)
  virtualisation.containerd.enable = true;

  #### Tools CNI and hooks require at runtime
  environment.systemPackages = with pkgs; [
    cni-plugins
    iptables
    iproute2
  ];

  #### CRITICAL: make binaries visible to containerd + CNI hooks
  #### This fixes: "failed to locate iptables: executable file not found in $PATH"
  systemd.services.containerd.path = with pkgs; [
    podman
    slirp4netns
    fuse-overlayfs
    iptables
    iproute2
    cni-plugins
  ];

  #### CNI bridge network (isolated container network)
  environment.etc."cni/net.d/10-bridge.conflist".text = builtins.toJSON {
    cniVersion = "1.0.0";
    name = "cni0";
    plugins = [
      {
        type = "bridge";
        bridge = "cni0";
        isGateway = true;
        ipMasq = true;
        promiscMode = true;
        ipam = {
          type = "host-local";
          ranges = [ [ { subnet = "10.0.0.0/16"; } ] ];
          routes = [ { dst = "0.0.0.0/0"; } ];
        };
      }
      {
        type = "portmap";
        capabilities.portMappings = true;
      }
      { type = "firewall"; }
      { type = "tuning"; }
    ];
  };

  #### Optional but recommended on NixOS
  networking.nftables.enable = true;

  #### Ensure networking is actually ready before containers start
  systemd.network.wait-online.enable = true;
}
