{ flakeDir, ... }:

{
  programs.bash = {
    enable = true;
    enableCompletion = true;
    historyControl = [ "ignoredups" "ignorespace" ];
    historyIgnore = [ "ls" "cd" "exit" ];
    shellAliases = {
      # Rebuild aliases (explicit path includes the local hardware module)
      nrb = "sudo nixos-rebuild switch --flake path:${flakeDir}";
      nrt = "sudo nixos-rebuild test --flake path:${flakeDir}";
      nrb-boot = "sudo nixos-rebuild boot --flake path:${flakeDir}";
      # Common shortcuts
      ll = "ls -la";
      la = "ls -A";
      l = "ls -CF";
    };
  };

  # Starship prompt is configured separately
  programs.starship.enable = true;
}
