{
  inputs,
  pkgs,
  lib,
  ...
}:

let
  cura5 = pkgs.appimageTools.wrapType2 rec {
    pname = "cura5";
    name = "cura5";
    version = "5.7.1";
    src = builtins.fetchurl {
      url = "https://github.com/Ultimaker/Cura/releases/download/${version}/UltiMaker-Cura-${version}-linux-X64.AppImage";
      sha256 =
        {
          "5.7.1" = "2d9303d1fa3c4d2943109b29bd391aef6e2562ae4482b3a50e4c0c92d5ea013c";
        }
        ."${version}";
    };
    extraPkgs = pkgs: with pkgs; [ ];
  };

  curaLauncher = pkgs.writeShellScriptBin "cura" ''
    # AppImage version of Cura loses current working directory and treats all paths relative to $HOME.
    # So we convert each of the files passed as argument to an absolute path.
    # This fixes use cases like `cd /path/to/my/files; cura mymodel.stl anothermodel.stl`.
    args=()
    for a in "$@"; do
      if [ -e "$a" ]; then
        a="$(realpath "$a")"
      fi
      args+=("$a")
    done
    exec "${cura5}/bin/cura5" "''${args[@]}"
  '';
in
{
  home.packages = [
    curaLauncher
  ];
}
