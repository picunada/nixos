{ pkgs, inputs, ... }:
{
  home.packages = with pkgs; [
    foot
    fuzzel
    discord
    vesktop
    telegram-desktop
    codex
    spotify
    bruno
    code-cursor
    claude-code
    zed-editor
    nautilus
    gcc
    rustc
    cargo
    rustfmt
    clippy
    rust-analyzer
    capitaine-cursors
    inputs.zen-browser.packages.${pkgs.stdenv.hostPlatform.system}.default
    inputs.noctalia.packages.${pkgs.stdenv.hostPlatform.system}.default
  ];
}
