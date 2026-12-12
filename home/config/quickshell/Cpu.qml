import QtQuick
import Quickshell
import Quickshell.Io

Stat {
    id: root

    property int usage: 0
    property real lastIdle: 0
    property real lastTotal: 0

    icon: "󰻠"
    iconColor: usage >= 85 ? Theme.red : Theme.lavender
    label: usage + "%"
    labelColor: usage >= 85 ? Theme.red : Theme.lavender

    Process {
        id: proc
        command: ["head", "-n1", "/proc/stat"]
        stdout: StdioCollector {
            id: out
            onStreamFinished: {
                const f = out.text.trim().split(/\s+/).slice(1).map(Number);
                if (f.length < 5) return;
                const idle = f[3] + f[4];
                const total = f.reduce((a, b) => a + b, 0);
                const dt = total - root.lastTotal;
                if (root.lastTotal > 0 && dt > 0)
                    root.usage = Math.round(100 * (1 - (idle - root.lastIdle) / dt));
                root.lastIdle = idle;
                root.lastTotal = total;
            }
        }
    }

    Timer {
        interval: 2000
        running: true
        repeat: true
        triggeredOnStart: true
        onTriggered: proc.running = true
    }

    onClicked: Quickshell.execDetached(["kitty", "-e", "btop"])
}
