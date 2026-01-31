{
  imports = [
    ../modules/system/user-accounts.nix
    ../modules/system/packages.nix
    ../modules/system/udev-rules.nix
  ];

  time.timeZone = "America/New_York";
  nixpkgs.config.allowUnfree = true;
}
