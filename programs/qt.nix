{ pkgs, ... }:
let
  # Catppuccin themes are named catppuccin-<variant>-<accent>; the directory
  # name must match the theme name below.
  kvantumVariant = "mocha";
  kvantumAccent = "blue";
  kvantumTheme = "catppuccin-${kvantumVariant}-${kvantumAccent}";

  # nixpkgs defaults to the Frappe flavour, so override it to Mocha.
  catppuccinKvantum = pkgs.catppuccin-kvantum.override {
    variant = kvantumVariant;
    accent = kvantumAccent;
  };

  # qt5ct and qt6ct share these settings; Papirus-Dark comes from gtk.nix.
  qtctSettings = {
    Appearance = {
      style = "kvantum";
      icon_theme = "Papirus-Dark";
    };
  };
in
{
  # Qt 5/6 integration. "qtct" installs qt5ct/qt6ct and sets
  # QT_QPA_PLATFORMTHEME; "kvantum" installs the Kvantum style plugins.
  qt = {
    enable = true;
    platformTheme.name = "qtct";
    style.name = "kvantum";

    # Install the Catppuccin theme and select it in kvantum.kvconfig.
    kvantum = {
      enable = true;
      themes = [ catppuccinKvantum ];
      settings.General.theme = kvantumTheme;
    };

    # Same settings for Qt5 and Qt6.
    qt5ctSettings = qtctSettings;
    qt6ctSettings = qtctSettings;
  };
}
