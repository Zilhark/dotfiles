{
  lib,
  config,
  pkgs,
  ...
}:
{
  config = lib.mkIf config.my.subsystems.fonts.enable {
    fonts.packages = with pkgs; [
      fira-code
      font-awesome
      noto-fonts
      noto-fonts-cjk-sans
      # If you truly want "FiraCode Nerd Font" etc. make sure you also install nerd fonts:
      # nerd-fonts.fira-code
      # nerd-fonts.jetbrains-mono
      # nerd-fonts.iosevka
    ];

    fonts.fontconfig = {
      enable = true;
      defaultFonts = {
        monospace = [
          "FiraCode Nerd Font"
          "JetBrainsMono Nerd Font"
          "Iosevka Nerd Font"
        ];
        serif = [
          "Noto Serif"
          "Noto Color Emoji"
        ];
        sansSerif = [
          "Noto Sans"
          "Noto Color Emoji"
        ];
        emoji = [ "Noto Color Emoji" ];
      };
      antialias = true;
      hinting.enable = true;
      subpixel.rgba = "rgb";
    };
  };
}
