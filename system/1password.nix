{ pkgs, lib, ... }:
{
  programs._1password.enable = true;
  programs._1password-gui = {
    enable = true;
    polkitPolicyOwners = [ "xlayst" ];
  };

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
      user.signingKey = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIGkWAeDtfmVSi0vGJ/BDHHi8NPxXMCMrO4YW5uwCDClQ";
    };
  };
}
