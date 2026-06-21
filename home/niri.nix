{ ... }:
{
  xdg.configFile."niri/config.kdl".text = ''
    spawn-at-startup "noctalia-shell"

    environment {
        ELECTRON_OZONE_PLATFORM_HINT "auto"
        QT_QPA_PLATFORM "wayland"
        QT_QPA_PLATFORMTHEME "gtk3"
        QT_WAYLAND_DISABLE_WINDOWDECORATION "1"
        XDG_CURRENT_DESKTOP "niri"
        XDG_SESSION_TYPE "wayland"
    }

    debug {
      // Allows notification actions and window activation from Noctalia.
      honor-xdg-activation-with-invalid-serial
    }

    prefer-no-csd
    screenshot-path null

    hotkey-overlay {
        skip-at-startup
    }

    cursor {
        xcursor-theme "capitaine-cursors"
        xcursor-size 32
    }

    input {
        keyboard {
            numlock
            xkb {
                layout "us,ru"
                options "grp:caps_toggle"
            }
        }
        touchpad {
            tap
            natural-scroll
        }
        mouse {
            accel-profile "flat"
            accel-speed 0.0
        }
        focus-follows-mouse max-scroll-amount="5%"
        workspace-auto-back-and-forth
    }

    output "Dell Inc. AW2725D 9JVF784" {
        mode "2560x1440@279.961"
        scale 1
    }

    layout {
        gaps 8
        center-focused-column "always"
        default-column-display "tabbed"
        preset-column-widths {
            proportion 0.89
            proportion 0.8
            proportion 0.86
        }
        focus-ring {
            off
            active-color "#aaaaaa"
            inactive-color "#111111"
            urgent-color "#dddddd"
        }
        border {
            width 2
            active-color "#aaaaaa"
            inactive-color "#111111"
            urgent-color "#dddddd"
        }
        shadow {
            on
            color "#00000070"
        }
        tab-indicator {
            active-color "#aaaaaa"
            inactive-color "#5d4545"
            urgent-color "#dddddd"
        }
        insert-hint {
            color "#00000000"
        }
    }

    animations {
        workspace-switch {
            spring damping-ratio=1.0 stiffness=1000 epsilon=0.0001
        }
        window-open {
            duration-ms 200
            curve "ease-out-quad"
        }
        window-close {
            duration-ms 200
            curve "ease-out-cubic"
        }
        horizontal-view-movement {
            spring damping-ratio=1.0 stiffness=900 epsilon=0.0001
        }
        window-movement {
            spring damping-ratio=1.0 stiffness=800 epsilon=0.0001
        }
        window-resize {
            spring damping-ratio=1.0 stiffness=1000 epsilon=0.0001
        }
        config-notification-open-close {
            spring damping-ratio=0.6 stiffness=1200 epsilon=0.001
        }
        screenshot-ui-open {
            duration-ms 300
            curve "ease-out-quad"
        }
        overview-open-close {
            spring damping-ratio=1.0 stiffness=900 epsilon=0.0001
        }
    }

    blur {
      passes 3        // more passes = stronger blur (default: 3)
      offset 3.0      // sample distance per pass (default: 3.0)
      noise 0.03      // grain overlay (default: 0.02)
      saturation 1.0  // color saturation boost (default: 1.5)
    }

    window-rule {
        geometry-corner-radius 20 // Set every window radius to 20
        clip-to-geometry true
    }

    window-rule {
        match app-id="^kitty$"
        draw-border-with-background false

        background-effect {
            blur true
        }
    }

     // if you use steam you will probably like these
    window-rule {
        match app-id="steam"
        exclude title=r#"^[Ss]team$"#
        open-floating true
    }

    window-rule {
       match app-id="steam" title=r#"^notificationtoasts_\d+_desktop$"#
       default-floating-position x=10 y=10 relative-to="bottom-right"
       open-focused false
    }

    layer-rule {
      match namespace="^noctalia-overview*"
      place-within-backdrop true
    }

    layer-rule {
      match namespace="^noctalia-(background|launcher-overlay|dock)-.*$"
      background-effect {
        xray false
      }
    }

    window-rule {
    match app-id="gamescope"
    open-fullscreen true
    }

    binds {
        Mod+Shift+Escape { show-hotkey-overlay; }

        Mod+Return hotkey-overlay-title="Open Terminal: Kitty" { spawn "kitty"; }
        Mod+Space hotkey-overlay-title="Open App Launcher" { spawn-sh "noctalia-shell ipc call launcher toggle"; }
        Mod+W hotkey-overlay-title="Open Browser: zen-beta" { spawn "zen-beta"; }
        Mod+Alt+L hotkey-overlay-title="Lock Screen" { spawn-sh "noctalia-shell ipc call lockScreen lock"; }
        Mod+Shift+Q hotkey-overlay-title="Session Menu" { spawn-sh "noctalia-shell ipc call sessionMenu toggle"; }
        Mod+Comma hotkey-overlay-title="noctalia-shell settings" { spawn-sh "noctalia-shell ipc call settings open"; }
        Mod+P hotkey-overlay-title="Wallpaper selector" { spawn-sh "noctalia-shell ipc call wallpaper toggle"; }
        Mod+Period hotkey-overlay-title="Open 1Password" { spawn "1password"; }
        Ctrl+Alt+T { spawn-sh "noctalia-shell ipc call wallpaper toggle"; }
        Mod+E hotkey-overlay-title="File Manager: Nautilus" { spawn "nautilus"; }

        XF86AudioRaiseVolume allow-when-locked=true { spawn-sh "noctalia-shell ipc call volume increase"; }
        XF86AudioLowerVolume allow-when-locked=true { spawn-sh "noctalia-shell ipc call volume decrease"; }
        XF86AudioMute allow-when-locked=true { spawn-sh "noctalia-shell ipc call volume muteOutput"; }
        XF86AudioMicMute allow-when-locked=true { spawn-sh "noctalia-shell ipc call volume muteInput"; }
        XF86AudioNext allow-when-locked=true { spawn-sh "noctalia-shell ipc call media next"; }
        XF86AudioPrev allow-when-locked=true { spawn-sh "noctalia-shell ipc call media previous"; }
        XF86AudioPlay allow-when-locked=true { spawn-sh "noctalia-shell ipc call media playPause"; }
        XF86AudioPause allow-when-locked=true { spawn-sh "noctalia-shell ipc call media playPause"; }
        XF86MonBrightnessUp allow-when-locked=true { spawn-sh "noctalia-shell ipc call brightness increase"; }
        XF86MonBrightnessDown allow-when-locked=true { spawn-sh "noctalia-shell ipc call brightness decrease"; }

        Mod+Q { close-window; }

        Mod+Left { focus-column-left; }
        Mod+H { focus-column-left; }
        Mod+Right { focus-column-right; }
        Mod+L { focus-column-right; }
        Mod+K { focus-window-up; }
        Mod+J { focus-window-down; }

        Mod+Ctrl+Left { move-column-left; }
        Mod+Ctrl+H { move-column-left; }
        Mod+Ctrl+Right { move-column-right; }
        Mod+Ctrl+L { move-column-right; }
        Mod+Ctrl+Up { move-window-up; }
        Mod+Ctrl+K { move-window-up; }
        Mod+Ctrl+Down { move-window-down; }
        Mod+Ctrl+J { move-window-down; }

        Mod+Home { focus-column-first; }
        Mod+End { focus-column-last; }
        Mod+Ctrl+Home { move-column-to-first; }
        Mod+Ctrl+End { move-column-to-last; }

        Mod+Shift+Left { focus-monitor-left; }
        Mod+Shift+Right { focus-monitor-right; }
        Mod+Shift+Up { focus-monitor-up; }
        Mod+Shift+Down { focus-monitor-down; }

        Mod+Up { focus-workspace-up; }
        Mod+Down { focus-workspace-down; }

        Mod+Shift+Ctrl+Left { move-column-to-monitor-left; }
        Mod+Shift+Ctrl+Right { move-column-to-monitor-right; }
        Mod+Shift+Ctrl+Up { move-column-to-monitor-up; }
        Mod+Shift+Ctrl+Down { move-column-to-monitor-down; }

        Mod+WheelScrollDown cooldown-ms=150 { focus-workspace-down; }
        Mod+WheelScrollUp cooldown-ms=150 { focus-workspace-up; }
        Mod+Ctrl+WheelScrollDown cooldown-ms=150 { move-column-to-workspace-down; }
        Mod+Ctrl+WheelScrollUp cooldown-ms=150 { move-column-to-workspace-up; }

        Mod+WheelScrollRight { focus-column-right; }
        Mod+WheelScrollLeft { focus-column-left; }
        Mod+Ctrl+WheelScrollRight { move-column-right; }
        Mod+Ctrl+WheelScrollLeft { move-column-left; }

        Mod+Shift+WheelScrollDown { focus-column-right; }
        Mod+Shift+WheelScrollUp { focus-column-left; }
        Mod+Ctrl+Shift+WheelScrollDown { move-column-right; }
        Mod+Ctrl+Shift+WheelScrollUp { move-column-left; }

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

        Mod+Ctrl+F { expand-column-to-available-width; }
        Mod+C { center-column; }
        Mod+Ctrl+C { center-visible-columns; }
        Mod+Minus { set-column-width "-10%"; }
        Mod+Equal { set-column-width "+10%"; }
        Mod+Shift+Minus { set-window-height "-10%"; }
        Mod+Shift+Equal { set-window-height "+10%"; }

        Mod+T { toggle-window-floating; }
        Mod+F { fullscreen-window; }

        Ctrl+Shift+1 { screenshot; }
        Ctrl+Shift+2 { screenshot-screen; }
        Ctrl+Shift+3 { screenshot-window; }

        Mod+Escape allow-inhibiting=false { toggle-keyboard-shortcuts-inhibit; }
        Ctrl+Alt+Delete { spawn-sh "noctalia-shell ipc call sessionMenu toggle"; }
        Mod+Shift+P { power-off-monitors; }
        Mod+O repeat=false { toggle-overview; }
    }
  '';
}
