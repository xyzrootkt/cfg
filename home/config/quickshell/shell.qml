//@ pragma UseQApplication
import QtQuick
import Quickshell
import Quickshell.Io

// Entry point. IPC (bound in niri):
//   quickshell ipc call wallpaper toggle | random
//   quickshell ipc call power toggle
ShellRoot {
    Variants {
        model: Quickshell.screens
        Bar {}
    }

    WallpaperPicker {}
    PowerMenu {}
    Osd {}

    // Touch the singletons so their background processes start immediately.
    Component.onCompleted: { Backlight.available; Notifs.count; Niri.workspaces; }

    IpcHandler {
        target: "wallpaper"
        function toggle(): void { Ui.powerOpen = false; Ui.pickerOpen = !Ui.pickerOpen; }
        function random(): void { Ui.randomWallpaper(); }
    }

    IpcHandler {
        target: "power"
        function toggle(): void { Ui.pickerOpen = false; Ui.powerOpen = !Ui.powerOpen; }
    }
}
