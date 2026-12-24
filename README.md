# NixOS Umbriel

Personal NixOS + Home Manager flake configuration for a machine running the [Umbriel](https://github.com/noctalia-dev/umbriel) Wayland compositor with the [Noctalia](https://github.com/noctalia-dev/noctalia) shell.

- **Hostname**: `nixos`
- **User**: `gary`
- **NixOS and Home Manager state version**: 26.11
- **Timezone**: America/Edmonton
- **Graphics**: Intel HD 4600 / Haswell (legacy i965 VA-API via `intel-vaapi-driver`, matching the Niri repo)
- **Filesystem**: Btrfs with zstd compression and dedicated subvolumes

## Features

- Flake-based NixOS + Home Manager setup
- Umbriel compositor (scrolling layout, Catppuccin Mocha theming)
- Noctalia shell (autostarted) with Luciole as the default file manager (Super+E and folder MIME handler)
- Modular program configurations under `programs/`
- PipeWire audio, Bluetooth, NetworkManager, power profiles
- zram swap, systemd-boot, Intel microcode + redistributable firmware
- Cachix for pre-built Umbriel binaries (`noctalia.cachix.org`)
- `nh` for convenient rebuilds and store cleanup
- Default editor: micro; browser: Firefox; terminal: Alacritty

## Directory layout

```
.
├── flake.nix                  # Flake inputs and nixosConfiguration
├── flake.lock
├── configuration.nix          # System configuration
├── hardware-configuration.nix # Hardware (generated; do not edit by hand)
├── home.nix                   # Home Manager entry point
└── programs/                  # Modular Home Manager configs
    ├── umbriel.nix            # Umbriel compositor config (TOML)
    ├── noctalia.nix
    ├── packages.nix
    ├── shell.nix
    ├── starship.nix
    ├── alacritty.nix
    ├── neovim.nix
    ├── git.nix
    ├── gtk.nix
    ├── qt.nix
    ├── luciole.nix
    ├── fastfetch.nix
    └── development.nix
```

## Inputs

- `nixpkgs` — nixos-unstable
- `home-manager` — master
- `umbriel` — noctalia-dev/umbriel (cachix branch)
- `noctalia` — noctalia-dev/noctalia (cachix branch)
- `luciole` — noctalia-dev/luciole (follows the primary unstable nixpkgs input)

All nixpkgs inputs track `nixos-unstable`. The primary lock is the same 26.11-era revision as the Niri repo; Umbriel uses its own unstable revision to retain upstream binary-cache compatibility. No stable release channel is mixed in. The lock file pins exact revisions for reproducibility, and the rolling channel will advance past 26.11. `system.stateVersion` and `home.stateVersion` are compatibility baselines, not channel selections. Review updates before changing the lock file.

## Installation / rebuild

Clone the repo (or copy the files) to the location expected by the config:

```bash
# Expected flake directory (see flake.nix)
mkdir -p ~/nixos
# then place the files there, or:
git clone https://github.com/gary21828/umbriel.git ~/nixos
```

Rebuild:

```bash
cd ~/nixos
nixos-rebuild build --flake .#nixos
sudo nixos-rebuild switch --flake .#nixos
# or with nh:
nh os switch
```

Home Manager is integrated as a NixOS module, so user config is applied automatically on rebuild.

### First-time notes

- Hardware config is machine-specific. On a new machine use its generated hardware configuration and merge carefully. If the file is untracked, build/switch using `--flake "path:$PWD#nixos"` from a clean checkout (untracked files can be copied to the Nix store).
- On an existing installation, retain the original system and Home Manager state versions unless you have reviewed all migration implications; upgrading the package channel alone does not require changing either state version.
- Before activating, verify the Btrfs UUIDs and subvolume names against the target machine. The checked-in root/home/nix use a different UUID from `/.snapshots` and `/var/log`; confirm this is intentional or adapt the mount definitions to the generated layout. Do not create or format partitions just to match these example values. The configured subvolumes must already exist for mounts to succeed.
- Ensure the `noctalia.cachix.org` substituter is trusted (already configured in the flake).

## Keybinds (Umbriel)

- Super (Mod) + T → Alacritty
- Super + E → Luciole
- Super + B → Firefox
- Super + D / Space → Noctalia launcher
- Super + S → Control center
- Super + Q → Close window
- Super + O → Workspace overview
- Super + Escape → Quit session (with confirmation)

See `programs/umbriel.nix` for the full keybind set (scrolling layout, media keys routed through Noctalia, screenshots, etc.).

## License

Personal config — use freely.
