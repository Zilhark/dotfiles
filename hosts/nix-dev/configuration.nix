{
  config,
  pkgs,
  lib,
  ...
}:

{
  imports = [
    ./hardware-configuration.nix

    ../../modules/my/options.nix
    ../../modules/my/defaults.nix
    ../../modules/my/inventory.nix
    ../../modules/my/policy-resolve.nix
    ../../modules/my/net-policy.nix

    ../../modules/subsystems/fonts.nix
    ../../modules/subsystems/graphics.nix
    ../../modules/subsystems/audio.nix
    ../../modules/subsystems/bluetooth.nix
    ../../modules/subsystems/printing.nix
    ../../modules/subsystems/wifi.nix

    ../../modules/roles/workstation-heavy.nix
    ../../.pki/security.nix
  ];

  nix.settings.trusted-users = [
    "root"
    "@wheel"
    "<cool_user>"
  ];

  boot = {
    loader = {
      systemd-boot.enable = true;
      efi.canTouchEfiVariables = true;
    };
    initrd = {
      luks.devices = {
        cryptroot = {
          device = "/dev/disk/by-uuid/29";
          preLVM = true;
        };
      };
    };
  };

  networking.hostName = "nix-dev";
  networking.nameservers = [ "192.168.1.1" ];
  networking.networkmanager.enable = true;

  environment.systemPackages = with pkgs; [
    appimage-run
    firejail
  ];

  system.stateVersion = "24.11";
}
