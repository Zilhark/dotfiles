{
  imports = [
    ../modules/system/i3.nix
  ];

  my.system.i3.enable = true;
  my.system.graphics.enable = false;
  my.system.docker.enable = false;
  my.system.adb.enable = false;
  my.system.vial.enable = false;

  documentation.enable = false;
  programs.command-not-found.enable = false;
}
