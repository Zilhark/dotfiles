{
  config,
  pkgs,
  lib,
  ...
}:

{
  options.my.system.firejail = {
    enable = lib.mkEnableOption "Enable Firejail with wrapped browsers at system level";
  };

  config = lib.mkIf config.my.system.firejail.enable {

    # Ensure the firejail package is installed
    environment.systemPackages = with pkgs; [
      firejail
      librewolf
      brave
      signal-desktop
    ];

    # Create wrappers for the apps
    environment.etc."firejail-wrappers.nix".text = ''
      #!/bin/sh
      # Example: wrapper for librewolf
      exec ${pkgs.firejail}/bin/firejail \
        --profile=${pkgs.firejail}/etc/firejail/librewolf.profile \
        --ignore=private-dev \
        --env=GTK_THEME=Adwaita:dark \
        ${pkgs.librewolf}/bin/librewolf "$@"
    '';

    environment.etc."firejail-wrappers-brave.nix".text = ''
      exec ${pkgs.firejail}/bin/firejail \
        --profile=${pkgs.firejail}/etc/firejail/chromium.profile \
        --env=GTK_THEME=Adwaita:dark \
        ${pkgs.brave}/bin/brave "$@"
    '';

    environment.etc."firejail-wrappers-signal.nix".text = ''
      exec ${pkgs.firejail}/bin/firejail \
        --profile=${pkgs.firejail}/etc/firejail/signal-desktop.profile \
        --env=GTK_THEME=Adwaita:dark \
        ${pkgs.signal-desktop}/bin/signal-desktop --enable-features=UseOzonePlatform --ozone-platform=wayland "$@"
    '';
  };
}
