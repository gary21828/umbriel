# NixOS Umbriel

Personal NixOS + Home Manager flake configuration for a machine running the [Umbriel](https://github.com/noctalia-dev/umbriel) Wayland compositor with the [Noctalia](https://github.com/noctalia-dev/noctalia) shell.

- **Hostname**: `nixos`
- **User**: `gary`
- **State version**: 26.05
- **Timezone**: America/Edmonton
- **Graphics**: Intel (media-driver + oneVPL)
- **Filesystem**: Btrfs with zstd compression and dedicated subvolumes

## Features

- Flake-based NixOS + Home Manager setup
- Umbriel compositor (scrolling layout, Catppuccin Mocha theming)
- Noctalia shell (autostarted) with Luciole file manager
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
- `luciole` — noctalia-dev/luciole

## Installation / rebuild

Clone the repo (or copy the files) to the location expected by the config:

```bash
# Expected flake directory (see flake.nix)
mkdir -p ~/nixos
# then place the files there, or:
git clone https://github.com/gary21828/nixos-umbriel.git ~/nixos
```

Rebuild:

```bash
cd ~/nixos
sudo nixos-rebuild switch --flake .#nixos
# or with nh:
nh os switch
```

Home Manager is integrated as a NixOS module, so user config is applied automatically on rebuild.

### First-time notes

- Hardware config is machine-specific. On a new machine run `nixos-generate-config` and merge carefully.
- Btrfs subvolumes (`@snapshots`, `@log`, etc.) must exist on disk before the mounts will succeed.
- Ensure the `noctalia.cachix.org` substituter is trusted (already configured in the flake).

## Keybinds (Umbriel)

Super (Mod) + T → Alacritty  
Super + E → Nautilus  
Super + B → Firefox  
Super + D / Space → Noctalia launcher  
Super + S → Control center  

See `programs/umbriel.nix` for the full keybind set (scrolling layout, media keys routed through Noctalia, screenshots, etc.).

## License

Personal config — use freely.
