{ pkgs, lib, ... }:

let
  # Initial Alacritty config. Written once; edit freely afterwards.
  # Colours come from Noctalia's generated theme.
  alacrittySeed = pkgs.writeText "alacritty.toml" ''
    [general]
    import = [
      "~/.config/alacritty/font.toml",
      "~/.config/alacritty/themes/noctalia.toml",
    ]

    [terminal.shell]
    program = "${pkgs.fish}/bin/fish"

    [window]
    opacity = 0.7
    decorations = "Full"

    [window.padding]
    x = 8
    y = 8
  '';

in
{
  # Alacritty terminal emulator
  programs.alacritty.enable = true;

  # Nix manages only the font and size (alacritty/font.toml).
  # alacritty/alacritty.toml is seeded once and then left to you.
  xdg.configFile."alacritty/font.toml".text = ''
    [font]
    size = 12.0

    [font.normal]
    family = "Maple Mono NF CN"
    style = "Regular"

    [font.bold]
    family = "Maple Mono NF CN"
    style = "Bold"

    [font.italic]
    family = "Maple Mono NF CN"
    style = "Italic"
  '';

  home.activation.alacrittyConfig = lib.hm.dag.entryAfter [ "linkGeneration" ] ''
    alacrittyConfig="$HOME/.config/alacritty/alacritty.toml"
    if [ -L "$alacrittyConfig" ]; then
      rm -f "$alacrittyConfig"
    fi
    if [ ! -e "$alacrittyConfig" ]; then
      install -Dm644 ${alacrittySeed} "$alacrittyConfig"
    fi
  '';
}
