pragma Singleton
import QtQuick
import Quickshell
import Quickshell.Io

// Screen brightness via brightnessctl (polled, so media keys update it too).
Singleton {
    id: root

    property bool available: false
    property int percent: 0
    property bool ready: false

    function change(delta) {
        Quickshell.execDetached(["brightnessctl", "set", delta > 0 ? delta + "%+" : (-delta) + "%-"]);
        poll.restart();
        proc.running = true;
    }

    Process {
        id: proc
        command: ["brightnessctl", "-m", "-c", "backlight"]
        stdout: StdioCollector {
            id: out
            onStreamFinished: {
                // name,class,current,percent%,max
                const f = out.text.trim().split(",");
                if (f.length < 4) { root.available = false; return; }
                const p = parseInt(f[3]);
                root.available = true;
                if (root.ready && p !== root.percent)
                    Ui.showOsd(p < 34 ? "󰃞" : p < 67 ? "󰃟" : "󰃠", p / 100);
                root.percent = p;
                root.ready = true;
            }
        }
    }

    Timer {
        id: poll
        interval: 1000
        running: true
        repeat: true
        triggeredOnStart: true
        onTriggered: proc.running = true
    }
}
