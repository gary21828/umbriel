{ pkgs, ... }:

{
  home.packages = with pkgs; [
    # Terminals and shells
    alacritty
    micro
    # File managers
    nautilus
    # Browsers
    firefox
    librewolf
    # Development
    git
    # Utilities
    fastfetch
    # Media
    mpv
    # Office / docs
    # (add as needed)
  ];
}
