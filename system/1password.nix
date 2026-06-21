{ pkgs, lib, ... }:
{
  programs._1password.enable = true;
  programs._1password-gui = {
    enable = true;
    # REPLACE: your username
    polkitPolicyOwners = [ "xlayst" ];
  };

  # REPLACE: add any other browsers you use (check their binary name in /run/current-system/sw/bin)
  environment.etc."1password/custom_allowed_browsers" = {
    text = ''
      zen-beta
    '';
    mode = "0755";
  };

  programs.git = {
    enable = true;
    config = {
      gpg.format = "ssh";
      "gpg \"ssh\"".program = "${lib.getExe' pkgs._1password-gui "op-ssh-sign"}";
      commit.gpgsign = true;
      # REPLACE: your SSH public key from 1Password (safe to commit - this is the public key)
      user.signingKey = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIGkWAeDtfmVSi0vGJ/BDHHi8NPxXMCMrO4YW5uwCDClQ";
    };
  };
}
