pragma Singleton
import QtQuick
import Quickshell
import Quickshell.Io

// swaync state (count + do-not-disturb), streamed from swaync-client.
Singleton {
    id: root

    property int count: 0
    property bool dnd: false

    function togglePanel() { Quickshell.execDetached(["swaync-client", "-t", "-sw"]); }
    function toggleDnd() { Quickshell.execDetached(["swaync-client", "-d", "-sw"]); }

    Process {
        id: proc
        running: true
        command: ["swaync-client", "-swb"]
        stdout: SplitParser {
            onRead: line => {
                try {
                    const j = JSON.parse(line);
                    root.count = parseInt(j.text) || 0;
                    root.dnd = String(j.alt || "").indexOf("dnd") !== -1;
                } catch (e) {}
            }
        }
        onExited: retry.start()
    }

    Timer {
        id: retry
        interval: 2000
        onTriggered: proc.running = true
    }
}
