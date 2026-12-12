import QtQuick
import Quickshell
import Quickshell.Io

Stat {
    id: root

    property int percent: 0

    icon: "󰍛"
    iconColor: Theme.sky
    label: percent + "%"
    labelColor: Theme.sky

    Process {
        id: proc
        command: ["cat", "/proc/meminfo"]
        stdout: StdioCollector {
            id: out
            onStreamFinished: {
                const total = Number((/MemTotal:\s+(\d+)/.exec(out.text) || [])[1] || 0);
                const avail = Number((/MemAvailable:\s+(\d+)/.exec(out.text) || [])[1] || 0);
                if (total > 0) root.percent = Math.round(100 * (total - avail) / total);
            }
        }
    }

    Timer {
        interval: 5000
        running: true
        repeat: true
        triggeredOnStart: true
        onTriggered: proc.running = true
    }

    onClicked: Quickshell.execDetached(["kitty", "-e", "btop"])
}
