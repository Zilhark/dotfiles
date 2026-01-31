{ lib, config, ... }:
let
  inherit (lib) mkDefault mkMerge mkIf;
in
{
  imports = [ ./options.nix ];

  config = mkMerge [
    # Global safe defaults (apply everywhere)
    {
      networking.firewall.enable = true;
      nixpkgs.config.allowUnfree = true;

      services.openssh.enable = true;
      services.openssh.settings.PasswordAuthentication = false;

      services.timesyncd.enable = true;

      # Default: keep machines tight unless a role opens ports.
      networking.firewall.allowedTCPPorts = mkDefault [ ];
      networking.firewall.allowedUDPPorts = mkDefault [ ];
    }

    # Profile: server (headless)
    (mkIf (config.my.profile == "server") {
      my.subsystems = {
        graphics.enable = mkDefault false;
        audio.enable = mkDefault false;
        bluetooth.enable = mkDefault false;
        printing.enable = mkDefault false;
        wifi.enable = mkDefault false;
      };
      users.mutableUsers = mkDefault false;
    })

    # Profile: workstation
    (mkIf (config.my.profile == "workstation") {
      my.subsystems = {
        graphics.enable = mkDefault true;
        audio.enable = mkDefault true;
        bluetooth.enable = mkDefault true;
        printing.enable = mkDefault true;
        wifi.enable = mkDefault false; # desktops often wired
        fonts.enable = mkDefault true;
      };
      users.mutableUsers = mkDefault true;
    })

    # Profile: laptop
    (mkIf (config.my.profile == "laptop") {
      my.subsystems = {
        graphics.enable = mkDefault true;
        audio.enable = mkDefault true;
        bluetooth.enable = mkDefault true;
        printing.enable = mkDefault true;
        wifi.enable = mkDefault true;
      };
      users.mutableUsers = mkDefault true;
    })
  ];
}
