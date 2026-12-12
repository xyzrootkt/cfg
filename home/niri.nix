{...}:
# niri config, written straight to ~/.config/niri/config.kdl.
# Check it after a rebuild with:  niri validate
{
  xdg.configFile."niri/config.kdl".text = ''
    input {
        keyboard {
            xkb {
                layout "pl"
            }
            numlock
        }

        touchpad {
            tap
            natural-scroll
            dwt
        }

        focus-follows-mouse max-scroll-amount="0%"
    }

    cursor {
        xcursor-theme "Bibata-Modern-Ice"
        xcursor-size 24
    }

    environment {
        NIXOS_OZONE_WL "1"
        MOZ_ENABLE_WAYLAND "1"
    }

    output "eDP-1" {
        scale 1
        position x=0 y=0
        focus-at-startup
    }

    output "HDMI-A-1" {
        scale 1
        position x=1920 y=0
    }

    prefer-no-csd

    hotkey-overlay {
        skip-at-startup
    }

    screenshot-path "~/Pictures/Screenshots/%Y-%m-%d_%H-%M-%S.png"

    layout {
        gaps 10
        center-focused-column "never"
        background-color "#11111b"

        preset-column-widths {
            proportion 0.33333
            proportion 0.5
            proportion 0.66667
        }

        default-column-width { proportion 0.5; }

        focus-ring {
            off
        }

        border {
            width 2
            active-color "#89b4fa"
            inactive-color "#313244"
            urgent-color "#f38ba8"
        }

        shadow {
            on
            softness 30
            spread 3
            offset x=0 y=5
            color "#00000055"
        }
    }

    animations {
        window-open {
            duration-ms 220
            curve "ease-out-expo"
        }
        workspace-switch {
            spring damping-ratio=0.9 stiffness=900 epsilon=0.0001
        }
    }

    window-rule {
        geometry-corner-radius 8
        clip-to-geometry true
    }

    window-rule {
        match app-id="^kitty$"
        match app-id="^cava$"
        match app-id="^fetch$"
        background-effect {
            blur true
        }
    }

    window-rule {
        match is-active=false
        opacity 0.85
        background-effect {
            blur true
        }
    }

    window-rule {
        match is-active=true
        opacity 0.95
        background-effect {
            blur true
        }
    }

    window-rule {
        match app-id="^cava$"
        open-floating true
        default-column-width { fixed 560; }
        default-window-height { fixed 420; }
        default-floating-position x=60 y=35 relative-to="bottom-right"
    }

    window-rule {
        match app-id="^fetch$"
        open-floating true
        default-column-width { fixed 400; }
        default-window-height { fixed 420; }
        default-floating-position x=35 y=30 relative-to="top-left"
    }

    window-rule {
        match app-id="^pavucontrol$"
        match app-id="^nm-connection-editor$"
        match app-id="^blueman-manager$"
        open-floating true
    }

    spawn-at-startup "noctalia"

    binds {
        Mod+Shift+Slash { show-hotkey-overlay; }

        Mod+Return hotkey-overlay-title="Terminal" { spawn "kitty"; }
        Mod+D hotkey-overlay-title="Launcher" { spawn "noctalia" "msg" "panel-toggle" "launcher"; }
        Mod+Space hotkey-overlay-title="Launcher" { spawn "noctalia" "msg" "panel-toggle" "launcher"; }
        Mod+A hotkey-overlay-title="Control center" { spawn "noctalia" "msg" "panel-toggle" "control-center"; }
        Mod+X hotkey-overlay-title="Power menu" { spawn "noctalia" "msg" "panel-toggle" "session"; }
        Mod+Alt+L hotkey-overlay-title="Lock" { spawn "noctalia" "msg" "session" "lock"; }
        Mod+Shift+V hotkey-overlay-title="Clipboard" { spawn "noctalia" "msg" "panel-toggle" "clipboard"; }
        Mod+Shift+N hotkey-overlay-title="Notifications" { spawn "noctalia" "msg" "panel-toggle" "notifications"; }
        Mod+Shift+W hotkey-overlay-title="Wallpapers" { spawn "noctalia" "msg" "panel-toggle" "wallpaper"; }
        Mod+Shift+Comma hotkey-overlay-title="Noctalia settings" { spawn "noctalia" "msg" "settings-toggle"; }
        Mod+Shift+I hotkey-overlay-title="Caffeine" { spawn "noctalia" "msg" "caffeine-toggle"; }
        Mod+Alt+N hotkey-overlay-title="Night mode" { spawn "noctalia" "msg" "night-toggle"; }
        Mod+Shift+C hotkey-overlay-title="Color picker" { spawn "noctalia" "msg" "panel-toggle" "color-picker"; }
        Ctrl+Alt+Delete hotkey-overlay-title="Processes" { spawn "noctalia" "msg" "panel-toggle" "processes"; }
        Mod+Shift+R hotkey-overlay-title="Restart shell" { spawn "sh" "-c" "pkill -x noctalia; sleep 1; exec noctalia"; }

        Mod+E hotkey-overlay-title="Files" { spawn "dolphin"; }
        Mod+B { spawn "firefox"; }
        Mod+C hotkey-overlay-title="Cava" { spawn "kitty" "--class" "cava" "-o" "background_opacity=0.92" "-o" "window_padding_width=20" "-e" "cava"; }
        Mod+Shift+F hotkey-overlay-title="Fetch" { spawn "kitty" "--class" "fetch" "--hold" "-o" "window_padding_width=14" "-e" "fastfetch"; }

        Mod+Q repeat=false { close-window; }
        Mod+V { toggle-window-floating; }
        Mod+Shift+Space { switch-focus-between-floating-and-tiling; }
        Mod+F { fullscreen-window; }
        Mod+M { maximize-column; }
        Mod+R { switch-preset-column-width; }
        Mod+Ctrl+R { reset-window-height; }
        Mod+W { toggle-column-tabbed-display; }
        Mod+Minus { set-column-width "-10%"; }
        Mod+Equal { set-column-width "+10%"; }
        Mod+Shift+Minus { set-window-height "-10%"; }
        Mod+Shift+Equal { set-window-height "+10%"; }
        Mod+Comma { consume-or-expel-window-left; }
        Mod+Period { consume-or-expel-window-right; }
        Mod+O repeat=false { toggle-overview; }

        Mod+H { focus-column-left; }
        Mod+L { focus-column-right; }
        Mod+K { focus-window-or-workspace-up; }
        Mod+J { focus-window-or-workspace-down; }

        Mod+Shift+H { move-column-left; }
        Mod+Shift+L { move-column-right; }
        Mod+Shift+K { move-window-up-or-to-workspace-up; }
        Mod+Shift+J { move-window-down-or-to-workspace-down; }

        Mod+Home { focus-column-first; }
        Mod+End  { focus-column-last; }

        Mod+Page_Up   { focus-workspace-up; }
        Mod+Page_Down { focus-workspace-down; }
        Mod+WheelScrollDown cooldown-ms=150 { focus-workspace-down; }
        Mod+WheelScrollUp   cooldown-ms=150 { focus-workspace-up; }
        Mod+WheelScrollRight { focus-column-right; }
        Mod+WheelScrollLeft  { focus-column-left; }

        Mod+1 { focus-workspace 1; }
        Mod+2 { focus-workspace 2; }
        Mod+3 { focus-workspace 3; }
        Mod+4 { focus-workspace 4; }
        Mod+5 { focus-workspace 5; }
        Mod+6 { focus-workspace 6; }
        Mod+7 { focus-workspace 7; }
        Mod+8 { focus-workspace 8; }
        Mod+9 { focus-workspace 9; }
        Mod+Shift+1 { move-column-to-workspace 1; }
        Mod+Shift+2 { move-column-to-workspace 2; }
        Mod+Shift+3 { move-column-to-workspace 3; }
        Mod+Shift+4 { move-column-to-workspace 4; }
        Mod+Shift+5 { move-column-to-workspace 5; }
        Mod+Shift+6 { move-column-to-workspace 6; }
        Mod+Shift+7 { move-column-to-workspace 7; }
        Mod+Shift+8 { move-column-to-workspace 8; }
        Mod+Shift+9 { move-column-to-workspace 9; }

        Print { screenshot; }
        Ctrl+Print { screenshot-screen; }
        Alt+Print { screenshot-window; }

        XF86AudioRaiseVolume allow-when-locked=true { spawn "noctalia" "msg" "volume-up"; }
        XF86AudioLowerVolume allow-when-locked=true { spawn "noctalia" "msg" "volume-down"; }
        XF86AudioMute        allow-when-locked=true { spawn "noctalia" "msg" "volume-mute"; }
        XF86AudioMicMute     allow-when-locked=true { spawn "wpctl" "set-mute" "@DEFAULT_AUDIO_SOURCE@" "toggle"; }
        XF86AudioPlay        allow-when-locked=true { spawn "playerctl" "play-pause"; }
        XF86AudioNext        allow-when-locked=true { spawn "playerctl" "next"; }
        XF86AudioPrev        allow-when-locked=true { spawn "playerctl" "previous"; }
        XF86MonBrightnessUp   allow-when-locked=true { spawn "noctalia" "msg" "brightness-up"; }
        XF86MonBrightnessDown allow-when-locked=true { spawn "noctalia" "msg" "brightness-down"; }

        Mod+Escape allow-inhibiting=false { toggle-keyboard-shortcuts-inhibit; }
        Mod+Shift+P { power-off-monitors; }
        Mod+Shift+E { quit; }
    }
  '';
}
