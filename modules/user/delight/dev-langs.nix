{ pkgs, ... }:
let
  py = pkgs.python311;
in
{
  home.packages = with pkgs; [

    # Python
    py
    python311Packages.pipx
    #python311Packages.black
    python311Packages.ruff
  ];
}
