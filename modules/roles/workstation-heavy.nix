{
  imports = [
    ../system/graphics.nix
    ../system/i3.nix
    ../system/browser.nix
    ../system/docker.nix
    ../system/adb.nix
    ../system/steam.nix
    ../system/user-accounts.nix
    ../system/packages.nix
    ../security/sops.nix
  ];

  my.profile = "workstation";

  my.system.graphics.enable = true;
  my.system.firejail.enable = true;
  my.system.i3.enable = true;
  my.system.docker.enable = false;
  my.system.adb.enable = false;
  my.system.steam.enable = true;
  programs.steam.enable = true;
}
