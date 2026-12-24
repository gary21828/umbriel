{
  description = "NixOS Umbriel config";

  inputs = {
    # Match the Niri configuration: use only the rolling nixos-unstable
    # package channel (the lock file records the exact 26.11-era revision).
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

    home-manager = {
      url = "github:nix-community/home-manager/master";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # Noctalia shell + Home Manager module. The package itself comes from
    # nixpkgs (noctalia) in home.nix, so it reuses the same nixpkgs input
    # instead of downloading a second copy.
    noctalia = {
      url = "github:noctalia-dev/noctalia/cachix";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # Wayland file manager. Its Home Manager module is wired up in home.nix;
    # follow our nixpkgs so the package reuses the same revision.
    luciole = {
      url = "github:noctalia-dev/luciole";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # Wayland compositor. Track the cachix branch so CI-cached binaries are
    # selected. Do NOT make its nixpkgs follow ours: the cache store paths are
    # built against the revision locked in Umbriel's own flake.lock.
    # That revision also comes from nixos-unstable, not a stable channel.
    umbriel.url = "github:noctalia-dev/umbriel/cachix";
  };

  outputs =
    {
      nixpkgs,
      home-manager,
      ...
    }@inputs:
    let
      hostname = "nixos";
      username = "gary";

      # Repo location used by programs.nh and shell rebuild aliases.
      flakeDir = "/home/${username}/nixos";
    in
    {
      nixosConfigurations.${hostname} = nixpkgs.lib.nixosSystem {
        specialArgs = {
          inherit hostname username flakeDir;
        };

        modules = [
          ./configuration.nix

          inputs.umbriel.nixosModules.default

          home-manager.nixosModules.home-manager

          {
            # Home Manager integrated as a NixOS module.
            home-manager = {
              useGlobalPkgs = true;
              useUserPackages = true;
              backupFileExtension = "backup";

              extraSpecialArgs = {
                inherit inputs flakeDir;
              };

              users.${username} = ./home.nix;
            };
          }
        ];
      };
    };
}
