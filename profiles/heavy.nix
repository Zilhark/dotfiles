{
  imports = [
    ../modules/system/graphics.nix
    ../modules/system/i3.nix
    ../modules/system/browser.nix
    ../modules/system/docker.nix
    ../modules/system/adb.nix
    ../modules/system/steam.nix
  ];

  my.system.graphics.enable = true;
  my.system.firejail.enable = true;
  my.system.i3.enable = true;
  my.system.docker.enable = true;
  my.system.adb.enable = false;
  my.system.vial.enable = false;
  my.system.steam.enable = true;

  boot.binfmt.emulatedSystems = [ "aarch64-linux" ];

  programs.steam.enable = true;
}
