{ inputs, ... }:

{
  # Noctalia shell configuration is handled via its Home Manager module
  # (imported in home.nix). Additional settings can go here.
  programs.noctalia = {
    enable = true;
    # settings can be expanded
  };
}
