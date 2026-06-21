{
  config,
  pkgs,
  inputs,
  ...
}:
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
    ./zed.nix
    ./git.nix
  ];

  # REPLACE: your username and home directory
  home.username = "xlayst";
  home.homeDirectory = "/home/xlayst";

  # WARNING: do not change stateVersion after first install - it is not a target version
  home.stateVersion = "26.05";

  gtk = {
    enable = true;
    iconTheme = {
      name = "Papirus-Dark";
      package = pkgs.papirus-icon-theme;
    };
  };

  # points SSH and git signing to the 1Password SSH agent socket
  home.sessionVariables.SSH_AUTH_SOCK = "${config.home.homeDirectory}/.1password/agent.sock";

  programs.ssh = {
    enable = true;
    enableDefaultConfig = false;
    settings."*".IdentityAgent = "${config.home.homeDirectory}/.1password/agent.sock";
  };
}
