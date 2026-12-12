import QtQuick
import Quickshell
import Quickshell.Wayland
import Quickshell.Services.Pipewire

// Volume / brightness popup at the bottom of the screen.
PanelWindow {
    id: root

    anchors.bottom: true
    margins.bottom: 90
    exclusionMode: ExclusionMode.Ignore
    implicitWidth: 300
    implicitHeight: 52
    color: "transparent"
    visible: Ui.osdVisible || card.opacity > 0

    WlrLayershell.namespace: "quickshell-osd"
    WlrLayershell.layer: WlrLayer.Overlay
    WlrLayershell.keyboardFocus: WlrKeyboardFocus.None

    mask: Region {}  // click-through

    // React to volume changes (keys, pavucontrol, scroll…), not at startup.
    readonly property var sink: Pipewire.defaultAudioSink
    property bool armed: false
    PwObjectTracker { objects: [Pipewire.defaultAudioSink] }
    Timer { interval: 2500; running: true; onTriggered: root.armed = true }

    Connections {
        target: root.sink?.audio ?? null
        function onVolumeChanged() { root.showVolume(); }
        function onMutedChanged() { root.showVolume(); }
    }

    function showVolume() {
        if (!armed || !sink?.audio) return;
        const v = sink.audio.volume;
        const icon = sink.audio.muted ? "󰝟" : v < 0.34 ? "󰕿" : v < 0.67 ? "󰖀" : "󰕾";
        Ui.showOsd(icon, sink.audio.muted ? 0 : v);
    }

    Rectangle {
        id: card
        anchors.fill: parent
        radius: 12
        color: Theme.base
        border.color: Theme.surface1
        border.width: 1
        opacity: Ui.osdVisible ? 1 : 0
        Behavior on opacity { NumberAnimation { duration: 160 } }

        Row {
            anchors.centerIn: parent
            spacing: 14

            Text {
                anchors.verticalCenter: parent.verticalCenter
                text: Ui.osdIcon
                color: Theme.sky
                font.family: Theme.font
                font.pixelSize: 20
            }

            Rectangle {
                anchors.verticalCenter: parent.verticalCenter
                width: 190
                height: 8
                radius: 4
                color: Theme.surface

                Rectangle {
                    width: parent.width * Ui.osdValue
                    height: parent.height
                    radius: 4
                    gradient: Gradient {
                        orientation: Gradient.Horizontal
                        GradientStop { position: 0; color: Theme.sky }
                        GradientStop { position: 1; color: Theme.mauve }
                    }
                    Behavior on width { NumberAnimation { duration: 90 } }
                }
            }

            Text {
                anchors.verticalCenter: parent.verticalCenter
                width: 34
                text: Math.round(Ui.osdValue * 100)
                color: Theme.text
                font.family: Theme.font
                font.pixelSize: 13
                font.bold: true
            }
        }
    }
}
