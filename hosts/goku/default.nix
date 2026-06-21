{ pkgs, ... }:
{
  imports = [ ./hardware.nix ];

  # REPLACE: change to your CPU architecture, e.g. "aarch64-linux" for ARM
  nixpkgs.hostPlatform = "x86_64-linux";

  boot.loader.systemd-boot.enable = true;
  boot.loader.systemd-boot.configurationLimit = 5;
  boot.loader.efi.canTouchEfiVariables = true;
  boot.loader.efi.efiSysMountPoint = "/boot";

  # REPLACE: your desired hostname
  networking.hostName = "nixos-goku";
  networking.networkmanager.enable = true;

  # REPLACE: your timezone - list at https://en.wikipedia.org/wiki/List_of_tz_database_time_zones
  time.timeZone = "America/Los_Angeles";

  services.pipewire = {
    enable = true;
    pulse.enable = true;
  };

  # virtual filesystem support (needed for Nautilus trash, MTP, etc.)
  services.gvfs.enable = true;

  xdg.portal = {
    enable = true;
    extraPortals = [ pkgs.xdg-desktop-portal-gtk ];
    config.common.default = "*";
  };

  # REPLACE: change "xlayst" to your username everywhere in this block
  users.users.xlayst = {
    isNormalUser = true;
    extraGroups = [
      "wheel"
      "networkmanager"
      "docker"
    ];
    shell = pkgs.fish;
  };

  virtualisation.docker.enable = true;

  programs.niri.enable = true;
  programs.firefox.enable = true;
  programs.fish.enable = true;

  services.displayManager.sddm = {
    enable = true;
    wayland.enable = true;
    settings.Theme = {
      CursorTheme = "capitaine-cursors";
      CursorSize = 32;
    };
  };

  # Pre-seed KWin display config for the sddm user so it starts at 280hz
  # instead of the EDID-preferred 60hz. refreshRate is in mHz.
  # REPLACE: update connector, edidIdentifier, modeSize, refreshRate for your monitor
  system.activationScripts.sddm-display-config = ''
    mkdir -p /var/lib/sddm/.config
    cat > /var/lib/sddm/.config/kcminputrc << 'EOF'
    [Mouse]
    cursorTheme=capitaine-cursors
    cursorSize=32
    EOF
    cat > /var/lib/sddm/.config/kwinoutputconfig.json << 'EOF'
    {
      "outputs": [
        {
          "connector": "DP-2",
          "edidIdentifier": "DEL:AW2725D:9JVF784",
          "enabled": true,
          "modeSize": { "width": 2560, "height": 1440 },
          "refreshRate": 279961,
          "position": { "x": 0, "y": 0 },
          "scale": 1,
          "transform": 0
        }
      ]
    }
    EOF
    chown -R sddm:sddm /var/lib/sddm/.config
  '';

  programs.qylock = {
    enable = true;
    # REPLACE: any theme directory name from github:Darkkal44/qylock/themes/
    theme = "minecraft";
  };

  services.netbird.enable = true;

  services.openssh.enable = true;

  nixpkgs.config.allowUnfree = true;
  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];

  environment.systemPackages = with pkgs; [
    vim
    wget
    capitaine-cursors
  ];

  # WARNING: do not change stateVersion after first install - it is not a target version
  system.stateVersion = "26.05";
}
