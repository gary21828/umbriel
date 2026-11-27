{ pkgs, ... }:

{
  # Papirus for all application icons. This writes the icon theme into
  # GTK 2/3/4 settings.ini and dconf (org/gnome/desktop/interface), so it is
  # picked up by GTK apps, Nautilus, Noctalia's tray and portal-aware apps.
  gtk = {
    enable = true;
    iconTheme = {
      name = "Papirus-Dark";
      package = pkgs.papirus-icon-theme;
    };
  };

  # GNOME / GTK interface font (used by Nautilus and other GNOME apps)
  dconf.settings = {
    "org/gnome/desktop/interface" = {
      font-name = "Noto Sans 13";
      document-font-name = "Noto Sans 13";
      monospace-font-name = "Noto Sans Mono 13";
    };
  };
}
