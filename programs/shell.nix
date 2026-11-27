{ config, pkgs, lib, ... }:

{
  programs.bash = {
    enable = true;
    enableCompletion = true;
    historyControl = [ "ignoredups" "ignorespace" ];
    historyIgnore = [ "ls" "cd" "exit" ];
    shellAliases = {
      # Rebuild aliases (flakeDir is passed via specialArgs)
      nrb = "sudo nixos-rebuild switch --flake ${config.home.homeDirectory}/nixos";
      nrt = "sudo nixos-rebuild test --flake ${config.home.homeDirectory}/nixos";
      nrb-boot = "sudo nixos-rebuild boot --flake ${config.home.homeDirectory}/nixos";
      # Common shortcuts
      ll = "ls -la";
      la = "ls -A";
      l = "ls -CF";
    };
  };

  # Starship prompt is configured separately
  programs.starship.enable = true;
}
