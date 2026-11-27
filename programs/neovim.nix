{ ... }:

{
  # Neovim editor with vi/vim aliases and nvim as the editor command
  programs.neovim = {
    enable = true;
    # Handled in home.nix: EDITOR/VISUAL are set to micro.
    defaultEditor = false;
    viAlias = true;
    vimAlias = true;
  };
}
