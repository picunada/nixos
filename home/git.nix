{ ... }:
{
  # Per-directory git signing key overrides via includeIf.
  # The global default signing key is set in system/1password.nix.
  # REPLACE: add a block per directory/key pair as needed.
  programs.git.includes = [
    {
      condition = "gitdir:~/work/";
      contents = {
        # REPLACE: SSH public key from 1Password for work identity
        user.signingKey = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIHlM9SoHuncnJwZaY+3LhhZGlbO6vpvqGvHvYmSBr62P";
      };
    }
  ];
}
