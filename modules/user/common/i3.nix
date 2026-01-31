# ~/nixos-config/home/modules/i3.nix
{ config, pkgs, ... }:

{
  xsession.enable = true;

  xsession.windowManager.i3 = {
    enable = true;
    config = {
      modifier = "Mod4"; # Super/Windows key
      terminal = "ghostty";

      # Keybindings
      keybindings =
        let
          mod = "Mod4";
        in
        {
          "${mod}+Return" = "exec ghostty";
          "${mod}+Shift+q" = "kill";
          "${mod}+h" = "focus left";
          "${mod}+j" = "focus down";
          "${mod}+k" = "focus up";
          "${mod}+l" = "focus right";
          "${mod}+Shift+h" = "move left";
          "${mod}+Shift+j" = "move down";
          "${mod}+Shift+k" = "move up";
          "${mod}+Shift+l" = "move right";
          "${mod}+v" = "split v";
          "${mod}+b" = "split h";
          "${mod}+f" = "fullscreen toggle";
          "${mod}+s" = "layout stacking";
          "${mod}+w" = "layout tabbed";
          "${mod}+e" = "layout toggle split";
          "${mod}+Shift+space" = "floating toggle";
          "${mod}+1" = "workspace 1";
          "${mod}+2" = "workspace 2";
          "${mod}+3" = "workspace 3";
          "${mod}+Shift+1" = "move container to workspace 1";
          "${mod}+Shift+2" = "move container to workspace 2";
          "${mod}+Shift+3" = "move container to workspace 3";
        };

      # Appearance
      bars = [
        {
          position = "top";
          colors = {
            background = "#222222";
            statusline = "#ffffff";
            separator = "#666666";
            focusedWorkspace = {
              background = "#4c7899";
              border = "#285577";
              text = "#ffffff";
            };
            inactiveWorkspace = {
              background = "#222222";
              border = "#333333";
              text = "#888888";
            };
          };
        }
      ];
    };
  };
}
