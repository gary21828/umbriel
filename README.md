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
├── hardware-configuration.nix # Machine-specific; supply locally (ignored by Git)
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

Supply the machine-specific hardware module before building. The repository imports `hardware-configuration.nix`, but intentionally does not track it. On an existing NixOS installation, copy the correct generated file into the checkout if it is missing:

```bash
cp /etc/nixos/hardware-configuration.nix ~/nixos/hardware-configuration.nix
```

If your existing checkout still tracks the hardware file, back it up **outside the checkout before pulling** this change, then restore it locally. On a fresh install, use the hardware file generated for the target machine instead. Do not commit this file.

Build first, then switch if the build succeeds:

```bash
cd ~/nixos
nixos-rebuild build --flake "path:$PWD#nixos" &&
  sudo nixos-rebuild switch --flake "path:$PWD#nixos"
# Optional alternative after a successful build:
# nh os switch "path:$PWD"
```

The explicit `path:` reference includes the ignored hardware file. Keep the checkout clean of unrelated private files, because Nix may copy untracked files into the store. The configured rebuild aliases and nh default also use a path reference.

Home Manager is integrated as a NixOS module, so user config is applied automatically on rebuild.

### First-time notes

- On an existing installation, retain the original system and Home Manager state versions unless you have reviewed all migration implications; upgrading the package channel alone does not require changing either state version.
- Before activating, verify the Btrfs UUIDs and subvolume names against the target machine. The extra mounts `/.snapshots` and `/var/log` still have hard-coded UUIDs in `configuration.nix`; compare those with the local root/home/nix filesystems and adapt them if needed. Do not create or format partitions just to match these example values. The configured subvolumes must already exist for mounts to succeed.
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
