pragma Singleton
import QtQuick
import Quickshell
import Quickshell.Io

// Shared UI state + actions (used by the bar, overlays and IPC).
Singleton {
    id: root

    readonly property string home: Quickshell.env("HOME")
    readonly property string wallpaperDir: home + "/Pictures/Wallpapers"
    readonly property string wallpaperLink: home + "/.cache/wallpaper"

    property bool pickerOpen: false
    property bool powerOpen: false
    property string currentWallpaper: ""

    // OSD
    property string osdIcon: ""
    property real osdValue: 0
    property bool osdVisible: false

    function showOsd(icon, value) {
        osdIcon = icon;
        osdValue = Math.max(0, Math.min(1, value));
        osdVisible = true;
        osdTimer.restart();
    }

    Timer {
        id: osdTimer
        interval: 1400
        onTriggered: root.osdVisible = false
    }

    // Wallpapers: awww does the transition, ~/.cache/wallpaper is a symlink
    // to the current one (hyprlock uses it as its background).
    function setWallpaper(path) {
        currentWallpaper = path;
        Quickshell.execDetached(["sh", "-c",
            'awww img "$1" --transition-type grow --transition-pos 0.5,0.5 --transition-fps 60 --transition-duration 1.2 && ln -sfn "$1" "$2"',
            "sh", path, wallpaperLink]);
    }

    function randomWallpaper() {
        randomProc.running = true;
    }

    Process {
        id: randomProc
        command: ["sh", "-c", 'find "$1" -maxdepth 1 -type f \\( -iname "*.png" -o -iname "*.jpg" -o -iname "*.jpeg" -o -iname "*.webp" -o -iname "*.gif" \\) | shuf -n1', "sh", root.wallpaperDir]
        stdout: StdioCollector {
            id: randomOut
            onStreamFinished: {
                const p = randomOut.text.trim();
                if (p !== "") root.setWallpaper(p);
            }
        }
    }

    Process {
        id: currentProc
        running: true
        command: ["readlink", "-f", root.wallpaperLink]
        stdout: StdioCollector {
            id: currentOut
            onStreamFinished: root.currentWallpaper = currentOut.text.trim()
        }
    }

    // Session actions
    function power(action) {
        powerOpen = false;
        const cmds = {
            lock: ["hyprlock"],
            logout: ["niri", "msg", "action", "quit", "--skip-confirmation"],
            suspend: ["systemctl", "suspend"],
            reboot: ["systemctl", "reboot"],
            shutdown: ["systemctl", "poweroff"]
        };
        if (cmds[action]) Quickshell.execDetached(cmds[action]);
    }
}
