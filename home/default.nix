{ config, pkgs, inputs, ... }:
{
  imports = [
    inputs.noctalia.homeModules.default
    ./niri.nix
    ./nvim.nix
    ./fish.nix
    ./kitty.nix
    ./gtk.nix
    ./packages.nix
    ./noctalia.nix
  ];

  home.username = "xlayst";
  home.homeDirectory = "/home/xlayst";
  home.stateVersion = "26.05";

  gtk = {
    enable = true;
    iconTheme = {
      name = "Papirus-Dark";
      package = pkgs.papirus-icon-theme;
    };
  };

  home.sessionVariables.SSH_AUTH_SOCK = "${config.home.homeDirectory}/.1password/agent.sock";

  programs.ssh = {
    enable = true;
    enableDefaultConfig = false;
    settings."*".IdentityAgent = "${config.home.homeDirectory}/.1password/agent.sock";
  };
}
