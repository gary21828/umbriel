{ ... }:

{
  # Umbriel compositor user configuration (TOML).
  # Check with: umbriel -c <this file> config validate
  xdg.configFile."umbriel/config.toml".text = ''
    # General
    # XWayland is built into Umbriel (enabled by default), so no
    # xwayland-satellite helper is needed.
    [general]
    autostart = [ "noctalia" ]
    show_cheatsheet = false

    # Nix passes these to every app in the session, so Qt theming works
    # without a fresh login (same as niri's `environment` block).
    [environment]
    QT_QPA_PLATFORMTHEME = "qt5ct"
    QT_STYLE_OVERRIDE = "kvantum"

    # Appearance (Catppuccin Mocha, matching the old niri config)
    [appearance]
    prefer_no_csd = true
    border_width = 3
    corner_radius = 10

    [appearance.blur]
    enabled = true
    optimized = true
    passes = 2
    radius = 3
    noise = 0.02
    brightness = 0.9
    contrast = 0.9
    saturation = 1.1

    [appearance.shadow]
    enabled = true
    softness = 24
    offset_x = 0
    offset_y = 4

    [colors]
    background = "#1e1e2eFF"
    backdrop = "#1e1e2eFF"

    [colors.border]
    focused = "#89b4faFF"
    unfocused = "#45475aFF"
    outer = "#1e1e2eFF"

    # Input
    [input.keyboard]
    layout = "us"
    numlock_toggle = true

    [input.cursor]
    theme = "Adwaita"
    size = 24

    [input.touchpad]
    tap = true
    natural_scroll = true

    [input.mouse]
    natural_scroll = true

    # Scrolling layout (the closest match to niri's columns)
    [layout]
    mode = "scrolling"
    gap = 12
    extent_presets = [ 0.333, 0.5, 0.667 ]

    [layout.scrolling]
    default_extent_fraction = 0.5

    # Keybinds. Defining this table replaces the built-in set, so every
    # wanted bind is listed here. Mod is Super in a native session.
    # Media keys are routed through Noctalia so its OSDs appear, and stay
    # available while the session is locked.
    [keybinds]

    # Apps and shell
    "Mod+T" = { action = "spawn alacritty", repeat = false }
    "Mod+E" = { action = "spawn luciole", repeat = false }
    "Mod+B" = { action = "spawn firefox", repeat = false }
    "Mod+Shift+B" = { action = "spawn librewolf", repeat = false }
    "Mod+D" = { action = "spawn noctalia msg panel-toggle launcher", repeat = false }
    "Mod+Space" = { action = "spawn noctalia msg panel-toggle launcher", repeat = false }
    "Mod+S" = { action = "spawn noctalia msg panel-toggle control-center", repeat = false }
    "Mod+Shift+Comma" = { action = "spawn noctalia msg settings", repeat = false }

    # The custom table replaces built-in binds. Restore explicit close,
    # overview and session-quit (with confirmation) shortcuts.
    "Mod+Q" = { action = "window-close", repeat = false }
    "Mod+O" = { action = "overview-toggle", repeat = false }
    "Mod+Escape" = { action = "session-quit", repeat = false }

    # Focus and movement
    "Mod+Left" = "window-focus-left"
    "Mod+Right" = "window-focus-right"
    "Mod+Up" = "window-focus-up"
    "Mod+Down" = "window-focus-down"
    "Mod+Shift+Left" = "column-move-left"
    "Mod+Shift+Right" = "column-move-right"
    "Mod+Shift+Up" = "window-move-up"
    "Mod+Shift+Down" = "window-move-down"

    # Workspaces
    "Mod+1" = "workspace-switch 1"
    "Mod+2" = "workspace-switch 2"
    "Mod+3" = "workspace-switch 3"
    "Mod+4" = "workspace-switch 4"
    "Mod+5" = "workspace-switch 5"
    "Mod+6" = "workspace-switch 6"
    "Mod+7" = "workspace-switch 7"
    "Mod+8" = "workspace-switch 8"
    "Mod+9" = "workspace-switch 9"
    "Mod+Shift+1" = "column-move-to-workspace 1"
    "Mod+Shift+2" = "column-move-to-workspace 2"
    "Mod+Shift+3" = "column-move-to-workspace 3"
    "Mod+Shift+4" = "column-move-to-workspace 4"
    "Mod+Shift+5" = "column-move-to-workspace 5"
    "Mod+Shift+6" = "column-move-to-workspace 6"
    "Mod+Shift+7" = "column-move-to-workspace 7"
    "Mod+Shift+8" = "column-move-to-workspace 8"
    "Mod+Shift+9" = "column-move-to-workspace 9"

    # Layout and window management
    "Mod+F" = { action = "window-toggle-fullscreen", repeat = false }
    "Mod+Ctrl+F" = { action = "window-toggle-maximize-to-edges", repeat = false }
    "Mod+C" = "column-center"
    "Mod+Minus" = "window-modify-primary-extent -0.1"
    "Mod+Equal" = "window-modify-primary-extent +0.1"
    "Mod+Shift+Minus" = "window-modify-secondary-extent -0.1"
    "Mod+Shift+Equal" = "window-modify-secondary-extent +0.1"
    "Mod+V" = { action = "window-toggle-floating", repeat = false }
    "Mod+Shift+V" = { action = "window-focus-switch-floating", repeat = false }
    "Mod+W" = { action = "column-toggle-tabbed", repeat = false }

    # Consume / expel
    "Mod+BracketLeft" = { action = "window-consume-or-expel-left", repeat = false }
    "Mod+BracketRight" = { action = "window-consume-or-expel-right", repeat = false }
    "Mod+Comma" = { action = "window-consume-from-left", repeat = false }
    "Mod+Period" = { action = "window-consume-or-expel-right", repeat = false }

    # Screenshots (Noctalia's IPC handles saving and its OSD)
    "Print" = { action = "spawn noctalia msg screenshot-region", repeat = false }
    "Ctrl+Print" = { action = "spawn noctalia msg screenshot-fullscreen", repeat = false }
    "Alt+Print" = { action = "spawn noctalia msg screenshot-window", repeat = false }

    # Media / brightness (Noctalia OSD and control center)
    "XF86AudioRaiseVolume" = { action = "spawn noctalia msg volume-up", allow_when_locked = true }
    "XF86AudioLowerVolume" = { action = "spawn noctalia msg volume-down", allow_when_locked = true }
    "XF86AudioMute" = { action = "spawn noctalia msg volume-mute", allow_when_locked = true, repeat = false }
    "XF86AudioPlay" = { action = "spawn noctalia msg media toggle", allow_when_locked = true, repeat = false }
    "XF86AudioNext" = { action = "spawn noctalia msg media next", allow_when_locked = true }
    "XF86AudioPrev" = { action = "spawn noctalia msg media previous", allow_when_locked = true }
    "XF86MonBrightnessUp" = { action = "spawn noctalia msg brightness-up", allow_when_locked = true }
    "XF86MonBrightnessDown" = { action = "spawn noctalia msg brightness-down", allow_when_locked = true }

    # Power
    "Mod+Shift+P" = { action = "dpms-off", repeat = false }

    # Window rules: later rules override earlier ones.
    [[window_rule]]
    blur = true
    blur_optimized = true

    [[window_rule]]
    match.app_id = '^dev.noctalia.Noctalia$'
    default_floating = true
    default_floating_size_px = { width = 1020, height = 900 }
  '';
}
