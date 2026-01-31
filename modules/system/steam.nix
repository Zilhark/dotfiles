{
  config,
  lib,
  pkgs,
  ...
}:

{
  options.my.system.steam.enable =
    lib.mkEnableOption "Enable Steam support (client + optional firewall ports)";

  config = lib.mkIf config.my.system.steam.enable {

    # Enable the Steam program
    programs.steam.enable = true;

    # Optional: automatically open firewall ports for Steam features
    programs.steam.remotePlay.openFirewall = true;
    programs.steam.dedicatedServer.openFirewall = true;
    programs.steam.localNetworkGameTransfers.openFirewall = true;

    # Include Steam runtime dependencies (if you want system packages too)
    environment.systemPackages = with pkgs; [
      steam
    ];
  };
}
