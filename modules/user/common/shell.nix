{ pkgs, ... }:

let
  myAliases = {
    ls = "eza --icons -l -T -L=1";
    cat = "bat";
    htop = "btm";
    fd = "fd -Lu";
    w3m = "w3m -no-cookie -v";
    fetch = "fastfetch";
    neofetch = "fastfetch";
    gitfetch = "onefetch";
    "," = "comma";
  };
in
{
  programs.zsh = {
    enable = true;
    autosuggestion.enable = true;
    syntaxHighlighting.enable = true;
    enableCompletion = true;
    shellAliases = myAliases;
    initExtra = ''
      PROMPT=" ◉ %U%F{magenta}%n%f%u@%U%F{blue}%m%f%u:%F{yellow}%~%f
       %F{green}→%f "
      RPROMPT="%F{red}▂%f%F{yellow}▄%f%F{green}▆%f%F{cyan}█%f%F{blue}▆%f%F{magenta}▄%f%F{white}▂%f"
      [ "$TERM" = "dumb" ] && unsetopt zle && PS1='$ '
      bindkey '^P' history-beginning-search-backward
      bindkey '^N' history-beginning-search-forward
      # direnv hook
      eval "$(direnv hook zsh)"
    '';
  };

  programs.bash = {
    enable = true;
    enableCompletion = true;
    shellAliases = myAliases;
    initExtra = ''
      eval "$(direnv hook bash)"
    '';
  };

  home.packages = with pkgs; [
    direnv
    nix-direnv
    comma
    fastfetch
    onefetch
    eza
    bat
    fd
    bottom
    ripgrep
    fzf
    w3m # if you actually use that alias
  ];

  programs.direnv = {
    enable = true;
    nix-direnv.enable = true;
  };
}
