{
  config,
  lib,
  pkgs,
  ...
}:

{
  xsession.windowManager.i3 = {
    enable = true;
    package = pkgs.i3-gaps;

    config = rec {
      modifier = "Mod4";
      terminal = "ghostty";

      fonts = {
        names = [ "FiraCode Nerd Font" ];
        size = 10.0;
      };

      gaps = {
        inner = 10;
        outer = 5;
        smartGaps = true;
        smartBorders = "on";
      };

      colors = {
        focused = {
          background = "#2E3440";
          border = "#5E81AC";
          childBorder = "#5E81AC";
          indicator = "#88C0D0";
          text = "#ECEFF4";
        };
        unfocused = {
          background = "#2E3440";
          border = "#3B4252";
          childBorder = "#3B4252";
          indicator = "#4C566A";
          text = "#D8DEE9";
        };
        focusedInactive = {
          background = "#2E3440";
          border = "#434C5E";
          childBorder = "#434C5E";
          indicator = "#4C566A";
          text = "#D8DEE9";
        };
        urgent = {
          background = "#BF616A";
          border = "#BF616A";
          childBorder = "#BF616A";
          indicator = "#BF616A";
          text = "#ECEFF4";
        };
      };

      keybindings =
        let
          mod = modifier;
        in
        lib.mkOptionDefault {
          # Terminal and launcher
          "${mod}+Return" = "exec ghostty";
          "${mod}+Shift+Return" = "exec ghostty -e tmux new-session -A -s main";
          "${mod}+d" = "exec rofi -show drun -theme nord";
          "${mod}+Shift+d" = "exec rofi -show window -theme nord";

          # Window management (vim-style)
          "${mod}+h" = "focus left";
          "${mod}+j" = "focus down";
          "${mod}+k" = "focus up";
          "${mod}+l" = "focus right";
          "${mod}+Shift+h" = "move left";
          "${mod}+Shift+j" = "move down";
          "${mod}+Shift+k" = "move up";
          "${mod}+Shift+l" = "move right";

          # Workspace navigation
          "${mod}+Tab" = "workspace next";
          "${mod}+Shift+Tab" = "workspace prev";
          "${mod}+grave" = "workspace back_and_forth";

          # Scratchpad
          "${mod}+Shift+minus" = "move scratchpad";
          "${mod}+minus" = "scratchpad show";

          # Screenshots
          "Print" = "exec maim -s | xclip -selection clipboard -t image/png";
          "Shift+Print" = "exec maim | xclip -selection clipboard -t image/png";

          # Media controls
          "XF86AudioRaiseVolume" = "exec --no-startup-id pactl set-sink-volume @DEFAULT_SINK@ +5%";
          "XF86AudioLowerVolume" = "exec --no-startup-id pactl set-sink-volume @DEFAULT_SINK@ -5%";
          "XF86AudioMute" = "exec --no-startup-id pactl set-sink-mute @DEFAULT_SINK@ toggle";
          "XF86AudioPlay" = "exec playerctl play-pause";
          "XF86AudioNext" = "exec playerctl next";
          "XF86AudioPrev" = "exec playerctl previous";

          # Screen locking
          "${mod}+Shift+x" = "exec i3lock-fancy -p";
        };

      # Workspace assignments
      assigns = {
        "1: term" = [ { class = "^Ghostty$"; } ];
        "2: web" = [
          { class = "^Brave-browser$"; }
          { class = "^LibreWolf$"; }
        ];
        "3: code" = [ { class = "^Code$"; } ];
        "4: chat" = [
          { class = "^Signal$"; }
          { class = "^Discord$"; }
        ];
      };

      startup = [
        {
          command = "feh --bg-scale ~/.background-image";
          notification = false;
        }
        {
          command = "dunst";
          notification = false;
        }
        {
          command = "xss-lock -- i3lock-fancy -p";
          notification = false;
        }
        { command = "ghostty -e tmux new-session -A -s main"; }
      ];

      bars = [
        {
          position = "top";
          statusCommand = "${pkgs.i3status-rust}/bin/i3status-rs ~/.config/i3status-rust/config.toml";
          fonts = {
            names = [
              "FiraCode Nerd Font"
              "Font Awesome 6 Free"
            ];
            size = 10.0;
          };
          colors = {
            background = "#2E3440";
            statusline = "#ECEFF4";
            separator = "#4C566A";
            focusedWorkspace = {
              background = "#5E81AC";
              border = "#5E81AC";
              text = "#ECEFF4";
            };
            activeWorkspace = {
              background = "#434C5E";
              border = "#434C5E";
              text = "#ECEFF4";
            };
            inactiveWorkspace = {
              background = "#3B4252";
              border = "#3B4252";
              text = "#D8DEE9";
            };
            urgentWorkspace = {
              background = "#BF616A";
              border = "#BF616A";
              text = "#ECEFF4";
            };
          };
        }
      ];
    };
  };

  # i3status-rust configuration
  home.file.".config/i3status-rust/config.toml".text = ''
    [theme]
    theme = "nord-dark"

    [icons]
    icons = "awesome6"

    [[block]]
    block = "disk_space"
    path = "/"
    info_type = "available"
    interval = 60
    warning = 20.0
    alert = 10.0

    [[block]]
    block = "memory"
    format = " $icon $mem_used_percents "
    format_alt = " $icon $swap_used_percents "

    [[block]]
    block = "cpu"
    interval = 1

    [[block]]
    block = "load"
    interval = 1
    format = " $icon $1m "

    [[block]]
    block = "networkmanager"
    on_click = "alacritty -e nmtui"
    interface_name_exclude = ["br\\-[0-9a-f]{12}", "docker\\d+"]

    [[block]]
    block = "sound"

    [[block]]
    block = "time"
    interval = 5
    format = " $timestamp.datetime(f:'%a %Y-%m-%d %H:%M') "
  '';
}
