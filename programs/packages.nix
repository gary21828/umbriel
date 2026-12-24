{ pkgs, ... }:

{
  # ---------------------------------------------------------------------------
  # Packages
  #
  # Only tools without a Home Manager module (or where the module would manage
  # config that should stay user-editable) are listed here. Tools with a
  # `programs.*` module are enabled in the second section instead (neovim is
  # in ./neovim.nix); enabling the module already installs the package, so
  # don't list them twice.
  # ---------------------------------------------------------------------------
  home.packages = with pkgs; [
    # Everyday CLI utilities
    jq # JSON processor
    htop # interactive process viewer
    unzip # .zip extraction
    p7zip # 7z/rar/etc. extraction (7z, 7za, 7zr)

    # Text and file inspection
    bat # cat with syntax highlighting (intentionally not aliased over cat)
    tree # directory tree viewer

    # Media
    ffmpeg # transcoding; also used by yt-dlp to merge streams
    yt-dlp # video/audio downloader

    # GUI applications without extra Home Manager config
    imv # image viewer
    mpv # video player
    foliate # ebook reader
    opencode # terminal AI coding agent
    featherpad # lightweight Qt editor

    # Adwaita provides the XCursor theme used by Umbriel; application icons come
    # from gtk.iconTheme in ./gtk.nix (Papirus).
    adwaita-icon-theme
  ];

  # ---------------------------------------------------------------------------
  # Program modules
  #
  # Each of these installs its package and optionally adds shell integration
  # or configuration. Bash itself is enabled in ./shell.nix, which is what the
  # `enableBashIntegration` defaults below key off.
  # ---------------------------------------------------------------------------
  programs = {
    # Terminal editor; EDITOR/VISUAL point to it (configuration.nix).
    micro.enable = true;

    # `ls`, `ll`, `la`, `lt` and `tree` aliases built on eza.
    eza.enable = true;

    # Ctrl+R history search, fuzzy completion and Alt+C directory jumping.
    fzf.enable = true;

    # find/grep replacements. No aliases are added unless extra options are
    # configured, so these behave like plain packages.
    fd.enable = true;
    ripgrep.enable = true;

    # Terminal file manager. The module also defines the `y` shell function,
    # which runs yazi and leaves the shell in the last visited directory.
    # yazi.enable = true;

    # Document viewer (bundles PDF, PostScript, DjVu and CBZ plugins).
    zathura.enable = true;

    # Browser.
    librewolf.enable = true;
  };

  # ---------------------------------------------------------------------------
  # Desktop integration
  # ---------------------------------------------------------------------------

  # programs.micro links ~/.config/micro/settings.json into the Nix store, which
  # makes micro's own `> settings` (and bindings/plugins) unsavable. Keep that
  # one file unmanaged so micro stays user-configurable at runtime; set
  # `programs.micro.settings` instead if you ever want it declarative.
  xdg.configFile."micro/settings.json".enable = false;

  # Luciole "Open With" handler for text files.
  #
  # The upstream `micro.desktop` entry is `Terminal=true`, and this session has
  # no default terminal registered with GIO, so launching it from a file manager
  # silently does nothing. Override the *same* desktop-file ID (`micro.desktop`)
  # so the mime associations in ../home.nix keep resolving, but run micro
  # inside Alacritty with `Terminal=false`.
  xdg.desktopEntries.micro = {
    name = "Micro";
    genericName = "Text Editor";
    comment = "A modern and intuitive terminal-based text editor";
    exec = "${pkgs.alacritty}/bin/alacritty -e ${pkgs.micro}/bin/micro %F";
    icon = "micro";
    terminal = false;
    categories = [ "Utility" "TextEditor" ];
    mimeType = [
      "text/plain"
      "text/markdown"
      "text/x-nix"
      "text/x-csrc"
      "text/x-chdr"
      "text/x-c++src"
      "text/x-c++hdr"
      "text/x-java"
      "text/x-python"
      "text/x-shellscript"
      "application/json"
      "application/xml"
      "text/css"
      "text/x-sql"
      "text/x-diff"
    ];
  };
}
