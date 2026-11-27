{ ... }:

{
  # Niri compositor user configuration
  xdg.configFile."niri/config.kdl".text = ''
    // Modern polished Niri config
    // https://niri-wm.github.io/niri/Configuration:-Introduction

    // Adwaita ships with the desktop packages and fixes
    // "error loading xcursor default@24: no default icon"
    cursor {
        xcursor-theme "Adwaita"
        xcursor-size 24
    }

    input {
        keyboard {
            xkb {
                layout "us"
            }
            numlock
        }

        touchpad {
            tap
            natural-scroll
            dwt
        }

        mouse {
            natural-scroll
        }
    }

    layout {
        gaps 12
        background-color "#1e1e2e"

        center-focused-column "never"

        preset-column-widths {
            proportion 0.33333
            proportion 0.5
            proportion 0.66667
        }

        default-column-width { proportion 0.5; }

        focus-ring {
            width 3
            active-color "#89b4fa"
            inactive-color "#45475a"
        }

        border {
            off
        }

        shadow {
            on
            softness 24
            spread 2
            offset x=0 y=4
            color "#1e1e2e80"
            draw-behind-window true
        }
    }

    prefer-no-csd

    // Qt apps need these to pick up the qt6ct/Kvantum theme. niri passes them
    // to every app it launches, so theming works without a fresh login.
    environment {
        QT_QPA_PLATFORMTHEME "qt5ct"
        QT_STYLE_OVERRIDE "kvantum"
    }

    // Allow Noctalia notification actions and window activation.
    debug {
        honor-xdg-activation-with-invalid-serial
    }

    screenshot-path "~/Pictures/Screenshots/Screenshot from %Y-%m-%d %H-%M-%S.png"

    // Rounded corners for all windows
    window-rule {
        geometry-corner-radius 10
        clip-to-geometry true
    }

    // Alacritty: distinct border
    window-rule {
        match app-id="Alacritty"
        border {
            on
            width 3
            active-color "#f9e2af"
            inactive-color "#585b70"
        }
        focus-ring {
            off
        }
    }

    // Firefox PiP floating
    window-rule {
        match app-id=r#"firefox$"# title="^Picture-in-Picture$"
        open-floating true
    }

    // Noctalia settings window floats
    window-rule {
        match app-id="dev.noctalia.Noctalia"
        open-floating true
        default-column-width { fixed 1080; }
        default-window-height { fixed 920; }
    }

    // Startup: Noctalia is the shell and notification daemon. niri starts
    // it directly (do not also enable a systemd user unit for it).
    spawn-at-startup "noctalia"

    binds {
        // Apps
        Mod+T { spawn "alacritty"; }
        Mod+E { spawn "nautilus"; }
        Mod+B { spawn "firefox"; }
        Mod+Shift+B { spawn "librewolf"; }
        Mod+D { spawn "noctalia" "msg" "panel-toggle" "launcher"; }
        Mod+Space { spawn "noctalia" "msg" "panel-toggle" "launcher"; }
        Mod+S { spawn "noctalia" "msg" "panel-toggle" "control-center"; }
        Mod+Shift+Comma { spawn "noctalia" "msg" "settings-toggle"; }
        Super+Alt+L { spawn "noctalia" "msg" "session" "lock"; }

        // Overview
        Mod+O { toggle-overview; }
        Mod+Shift+Slash { show-hotkey-overlay; }
        Alt+Tab { spawn "noctalia" "msg" "window-switcher" "hold"; }
        Alt+Shift+Tab { spawn "noctalia" "msg" "window-switcher" "hold" "reverse"; }

        // Close / quit
        Mod+Q { close-window; }
        Mod+Shift+E { quit; }
        Ctrl+Alt+Delete { quit; }

        // Focus
        Mod+Left  { focus-column-left; }
        Mod+Right { focus-column-right; }
        Mod+Up    { focus-window-up; }
        Mod+Down  { focus-window-down; }
        Mod+H     { focus-column-left; }
        Mod+L     { focus-column-right; }
        Mod+K     { focus-window-up; }
        Mod+J     { focus-window-down; }
        Mod+Home  { focus-column-first; }
        Mod+End   { focus-column-last; }

        // Move
        Mod+Ctrl+Left  { move-column-left; }
        Mod+Ctrl+Right { move-column-right; }
        Mod+Ctrl+Up    { move-window-up; }
        Mod+Ctrl+Down  { move-window-down; }
        Mod+Ctrl+H     { move-column-left; }
        Mod+Ctrl+L     { move-column-right; }
        Mod+Ctrl+K     { move-window-up; }
        Mod+Ctrl+J     { move-window-down; }
        Mod+Shift+Left  { move-column-to-monitor-left; }
        Mod+Shift+Right { move-column-to-monitor-right; }
        Mod+Shift+Up    { move-column-to-monitor-up; }
        Mod+Shift+Down  { move-column-to-monitor-down; }

        // Workspaces
        Mod+1 { focus-workspace 1; }
        Mod+2 { focus-workspace 2; }
        Mod+3 { focus-workspace 3; }
        Mod+4 { focus-workspace 4; }
        Mod+5 { focus-workspace 5; }
        Mod+6 { focus-workspace 6; }
        Mod+7 { focus-workspace 7; }
        Mod+8 { focus-workspace 8; }
        Mod+9 { focus-workspace 9; }
        Mod+Ctrl+1 { move-column-to-workspace 1; }
        Mod+Ctrl+2 { move-column-to-workspace 2; }
        Mod+Ctrl+3 { move-column-to-workspace 3; }
        Mod+Ctrl+4 { move-column-to-workspace 4; }
        Mod+Ctrl+5 { move-column-to-workspace 5; }
        Mod+Ctrl+6 { move-column-to-workspace 6; }
        Mod+Ctrl+7 { move-column-to-workspace 7; }
        Mod+Ctrl+8 { move-column-to-workspace 8; }
        Mod+Ctrl+9 { move-column-to-workspace 9; }
        Mod+Tab { focus-workspace-previous; }

        // Layout
        Mod+R       { switch-preset-column-width; }
        Mod+Shift+R { switch-preset-window-height; }
        Mod+Ctrl+R  { reset-window-height; }
        Mod+F       { maximize-column; }
        Mod+Shift+F { fullscreen-window; }
        Mod+Ctrl+F  { expand-column-to-available-width; }
        Mod+C       { center-column; }
        Mod+Minus   { set-column-width "-10%"; }
        Mod+Equal   { set-column-width "+10%"; }
        Mod+Shift+Minus { set-window-height "-10%"; }
        Mod+Shift+Equal { set-window-height "+10%"; }
        Mod+V       { toggle-window-floating; }
        Mod+Shift+V { switch-focus-between-floating-and-tiling; }
        Mod+W       { toggle-column-tabbed-display; }

        // Consume / expel
        Mod+BracketLeft  { consume-or-expel-window-left; }
        Mod+BracketRight { consume-or-expel-window-right; }
        Mod+Comma  { consume-window-into-column; }
        Mod+Period { expel-window-from-column; }

        // Screenshots
        Print      { screenshot; }
        Ctrl+Print { screenshot-screen; }
        Alt+Print  { screenshot-window; }

        // Media / brightness (Noctalia OSD and control center)
        XF86AudioRaiseVolume { spawn "noctalia" "msg" "volume-up"; }
        XF86AudioLowerVolume { spawn "noctalia" "msg" "volume-down"; }
        XF86AudioMute        { spawn "noctalia" "msg" "volume-mute"; }
        XF86AudioPlay        { spawn "noctalia" "msg" "media" "toggle"; }
        XF86AudioNext        { spawn "noctalia" "msg" "media" "next"; }
        XF86AudioPrev        { spawn "noctalia" "msg" "media" "previous"; }
        XF86MonBrightnessUp   { spawn "noctalia" "msg" "brightness-up"; }
        XF86MonBrightnessDown { spawn "noctalia" "msg" "brightness-down"; }

        // Power
        Mod+Shift+P { power-off-monitors; }
    }
  '';
}
