{
  config,
  pkgs,
  lib,
  ...
}:

{
  networking.hostName = "nix-dev";
  networking.networkmanager = {
    enable = true;
    dns = "systemd-resolved";
  };

  networking.nameservers = [ "192.168.1.1" ];

  services.resolved = {
    enable = true;
    # Optional static DNS (comment out if you prefer DHCP-provided):
    extraConfig = ''
      DNS=192.168.1.1
    '';
  };

  # Simple firewall
  networking.firewall = {
    enable = true;
    allowPing = true;
    allowedTCPPorts = [ 22 ]; # add others as needed
  };

  # Optional: Tailscale
  # services.tailscale.enable = true;
}
