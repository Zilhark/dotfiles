{
  config,
  pkgs,
  lib,
  ...
}:

{
  imports = [
    ../../profiles/base.nix
    ../../profiles/light.nix
    ../../modules/system/hardware-configuration.nix
  ];

  networking.hostName = "laptop1";
  networking.networkmanager.enable = true;

  system.stateVersion = "24.11";
}
