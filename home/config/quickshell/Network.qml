import QtQuick
import Quickshell
import Quickshell.Io

Stat {
    id: root

    property bool online: false

    icon: online ? "󰖩" : "󰖪"
    iconColor: online ? Theme.green : Theme.red
    label: online ? "Connected!" : "Offline"
    labelColor: online ? Theme.green : Theme.overlay

    Process {
        id: proc
        command: ["nmcli", "-t", "-f", "STATE", "general"]
        stdout: StdioCollector {
            id: out
            onStreamFinished: root.online = out.text.trim().startsWith("connected")
        }
    }

    Timer {
        interval: 5000
        running: true
        repeat: true
        triggeredOnStart: true
        onTriggered: proc.running = true
    }

    onClicked: Quickshell.execDetached(["nm-connection-editor"])
}
