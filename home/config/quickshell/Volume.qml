import QtQuick
import Quickshell
import Quickshell.Services.Pipewire

Stat {
    id: root

    readonly property var sink: Pipewire.defaultAudioSink
    readonly property bool muted: sink?.audio?.muted ?? false
    readonly property int vol: Math.round((sink?.audio?.volume ?? 0) * 100)

    PwObjectTracker { objects: [Pipewire.defaultAudioSink] }

    icon: muted ? "󰝟" : vol < 34 ? "󰕿" : vol < 67 ? "󰖀" : "󰕾"
    iconColor: muted ? Theme.overlay : Theme.text
    label: muted ? "muted" : vol + "%"
    labelColor: muted ? Theme.overlay : Theme.text

    onClicked: mouse => {
        if (mouse.button === Qt.RightButton) {
            if (sink?.audio) sink.audio.muted = !sink.audio.muted;
        } else {
            Quickshell.execDetached(["pavucontrol"]);
        }
    }

    onScrolled: wheel => {
        if (!sink?.audio) return;
        const step = wheel.angleDelta.y > 0 ? 0.05 : -0.05;
        sink.audio.volume = Math.max(0, Math.min(1.5, sink.audio.volume + step));
    }
}
