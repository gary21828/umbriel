{ pkgs, ... }:

{
  # Noctalia Shell (bar, launcher, notifications, lock screen, idle,
  # night light and control center). It replaces Waybar, Mako, Fuzzel,
  # Swaybg, Swayidle, Swaylock and wlsunset.
  programs.noctalia = {
    enable = true;
    package = pkgs.noctalia;

    settings = {
      shell = {
        font_family = "Noto Sans";
        time_format = "{:%H:%M}";
        date_format = "%a, %d %b";
        umbriel_overview_type_to_launch_enabled = true;
        umbriel_overview_close_on_launch_enabled = true;
        umbriel_audio_provider_enabled = false;
      };

      theme = {
        mode = "dark";
        source = "builtin";
        builtin = "Catppuccin";
      };

      # Keep Umbriel's solid backdrop instead of running a wallpaper daemon.
      wallpaper.enabled = false;
      backdrop.enabled = false;

      notification.enable_daemon = true;

      lockscreen = {
        enabled = true;
        lock_before_suspend = true;
      };

      idle.behavior = {
        lock = {
          enabled = true;
          timeout = 300;
          action = "lock";
        };
        "screen-off" = {
          enabled = true;
          timeout = 600;
          action = "screen_off";
        };
      };

      # Fixed 17:30-07:30 schedule, matching the old wlsunset setup.
      location = {
        auto_locate = false;
        address = "";
        custom_schedule = true;
        sunset = "17:30";
        sunrise = "07:30";
      };

      nightlight = {
        enabled = true;
        temperature_day = 5200;
        temperature_night = 3200;
      };

      bar.main = {
        position = "top";
        thickness = 34;
        start = [ "launcher" "workspaces" "active_window" ];
        center = [ "clock" ];
        end = [
          "media"
          "tray"
          "notifications"
          "clipboard"
          "network"
          "bluetooth"
          "volume"
          "brightness"
          "battery"
          "power_profile"
          "nightlight"
          "control-center"
          "session"
        ];
      };

      widget.clock = {
        format = "{:%a %d %b  %H:%M}";
      };
    };
  };
}
