{ inputs, ... }:

{
  # Noctalia Shell Home Manager module and modular user program configurations
  imports = [
    inputs.noctalia.homeModules.default
    inputs.luciole.homeModules.default

    ./programs/packages.nix
    ./programs/neovim.nix
    ./programs/git.nix
    ./programs/shell.nix
    ./programs/starship.nix
    ./programs/alacritty.nix
    ./programs/noctalia.nix
    ./programs/gtk.nix
    ./programs/qt.nix
    ./programs/umbriel.nix
    ./programs/luciole.nix
    ./programs/fastfetch.nix
    ./programs/development.nix
  ];

  # Keep unchanged after initial installation (username and homeDirectory are set by the NixOS module).
  home.stateVersion = "26.05";

  # Export XDG base directory environment variables
  xdg.enable = true;

  # Default applications. `enable` is required: without it Home Manager does
  # not manage `~/.config/mimeapps.list` at all and the entries below are
  # silently ignored.
  # (EDITOR/VISUAL are set system-wide in configuration.nix so that GUI apps
  # launched by niri see them, not just Home Manager shells.)
  xdg.mimeApps = {
    enable = true;
    defaultApplications = {
      "text/plain" = "micro.desktop";
      "text/markdown" = "micro.desktop";
      "text/x-nix" = "micro.desktop";
      "text/x-python" = "micro.desktop";
      "text/x-shellscript" = "micro.desktop";
      "application/json" = "micro.desktop";
      "application/xml" = "micro.desktop";
      "inode/directory" = "org.gnome.Nautilus.desktop";
      "text/html" = "firefox.desktop";
      "x-scheme-handler/http" = "firefox.desktop";
      "x-scheme-handler/https" = "firefox.desktop";
    };
  };
}
