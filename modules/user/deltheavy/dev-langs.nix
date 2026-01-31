{ pkgs, ... }:
let
  py = pkgs.python311;
in
{
  home.packages = with pkgs; [
    # C/C++ toolchain
    gcc
    # clang
    # clang-tools
    cmake
    gdb
    pkg-config

    # Python
    py
    python311Packages.pipx
    #python311Packages.black
    python311Packages.ruff
    python311Packages.uv
    pyright

    # Node / TS
    # nodejs_20
    # corepack # enables yarn/pnpm via `corepack enable`
    # typescript
    # eslint_d
    # typescript-language-server

    # Go
    # go
    # gopls
    # delve

    # Zig
    # zig
    # zls

    # SQLite
    # sqlite
    # sqlitebrowser

    # Godot
    godot_4

    # Common LSPs
    bash-language-server
    lua-language-server
  ];
}
