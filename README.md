# NixOS Config

My personal NixOS flake configuration. Niri (Wayland) compositor, Home Manager, 1Password SSH signing.

## Structure

```
nixos/
├── flake.nix               # Inputs and outputs
├── hosts/
│   └── goku/
│       ├── default.nix     # System config (users, services, boot)
│       └── hardware.nix    # Auto-generated, do not edit
├── home/
│   ├── default.nix         # Home Manager entry (username, SSH, GTK)
│   ├── packages.nix        # User packages
│   ├── niri.nix            # Wayland compositor config
│   ├── fish.nix            # Shell config
│   ├── kitty.nix           # Terminal config
│   ├── nvim.nix            # Neovim config
│   ├── gtk.nix             # GTK theming
│   ├── git.nix             # Per-directory git signing key overrides
│   ├── zed.nix             # Zed editor config
│   └── noctalia.nix        # Noctalia bar/shell config
└── system/
    └── 1password.nix       # 1Password + git SSH commit signing
```

## Stack

- **OS:** NixOS (nixos-unstable)
- **Compositor:** [Niri](https://github.com/YaLTeR/niri) (Wayland)
- **Bar/Shell:** [Noctalia](https://github.com/noctalia-dev/noctalia)
- **Display Manager:** SDDM (Wayland) + [Qylock](https://github.com/Darkkal44/qylock) Minecraft theme
- **Browser:** [Zen Browser](https://github.com/0xc000022070/zen-browser-flake)
- **Terminal:** Kitty
- **Shell:** Fish
- **Editor:** Neovim / Zed
- **VPN:** NetBird (WireGuard mesh)
- **Language:** Rust (rustc, cargo, rust-analyzer)
- **Runtime manager:** [mise](https://mise.jdx.dev/) — handles Node, Python, Go, and other language runtimes per-project
- **Password Manager:** 1Password (also used for SSH commit signing)

## Usage

### 1. Clone

```sh
git clone <your-repo> ~/nixos
```

### 2. Generate hardware config

```sh
nixos-generate-config --show-hardware-config > ~/nixos/hosts/goku/hardware.nix
```

### 3. Replace personal values

Search for `# REPLACE:` comments across the config:

```sh
grep -rn "REPLACE" ~/nixos
```

Key things to change:

| File | What to change |
|------|---------------|
| `flake.nix` | Hostname (`goku`), username (`xlayst`) |
| `hosts/goku/default.nix` | Hostname, timezone, username, architecture |
| `home/default.nix` | Username, home directory |
| `system/1password.nix` | Username, SSH public key, allowed browsers |
| `home/git.nix` | Per-directory signing keys (add blocks for each directory) |

### 4. Apply

```sh
sudo nixos-rebuild switch --flake ~/nixos#goku
```

Replace `goku` with whatever you named your host in `flake.nix`.

## Notes

- `system.stateVersion` and `home.stateVersion` should match the NixOS version you first installed with - do not update them
- The SSH public key in `system/1password.nix` is safe to commit (it's public)
- `wallhavenApiKey` in `noctalia.nix` is empty - fill it in if you want wallpaper auto-change from Wallhaven
- Git signing uses per-directory key overrides via `home/git.nix` - the default key is in `system/1password.nix`, add more `includeIf` blocks in `git.nix` for additional directories
- After installing NetBird, run `sudo netbird up` to connect to your mesh network
- [mise](https://mise.jdx.dev/) is configured in `home/fish.nix` with Fish integration — use `mise use node@lts`, `mise use python@3.12`, etc. to manage runtimes per-project via `.mise.toml`; it also handles dev tools like pnpm, bun, uv, and other CLI tools so you don't need to install them globally via Nix
- The Minecraft SDDM theme requires `minecraft.ttf` (Minecraft Regular font) - place it in the theme folder if text appears broken after login
- To switch Qylock themes, change `programs.qylock.theme` in `hosts/goku/default.nix` to any directory name from the [qylock themes list](https://github.com/Darkkal44/qylock/tree/main/themes)
