{ config, pkgs, ... }:

{
  programs.tmux = {
    enable = true;
    sensibleOnTop = true;

    # Ensure tmux supports truecolor
    terminal = "tmux-256color";

    # Your extra configuration goes here
    extraConfig = ''
      # Status bar
      set -g status-bg colour235
      set -g status-fg colour136
      set -g status-interval 2
      unbind C-b
        set-option -g prefix C-a
        bind-key C-a send-prefix

      # Vi mode in copy
      setw -g mode-keys vi

      # Mouse mode
      set -g mouse on

      # Split panes
      bind | split-window -h
      bind - split-window -v
      unbind '"'
      unbind %

      # Reload config
      bind r source-file ~/.config/tmux/tmux.conf \; display "Reloaded tmux.conf"
    '';
  };

  # optional: make tmux default shell entrypoint
  programs.zsh.initExtra = ''
    if [[ -z "$TMUX" ]] && command -v tmux >/dev/null; then
      exec tmux
    fi
  '';
}
