import QtQuick
import Quickshell
import Quickshell.Wayland

PanelWindow {
    id: panel

    required property var modelData
    screen: modelData

    anchors {
        top: true
        left: true
        right: true
    }
    margins {
        top: 4
        left: 6
        right: 6
    }
    implicitHeight: 32
    color: "transparent"

    WlrLayershell.namespace: "quickshell-bar"

    Rectangle {
        anchors.fill: parent
        radius: 6
        color: Theme.bar

        // ── left ──
        Row {
            anchors.left: parent.left
            anchors.leftMargin: 14
            anchors.verticalCenter: parent.verticalCenter
            spacing: 20

            Stat {
                anchors.verticalCenter: parent.verticalCenter
                icon: ""
                iconColor: Theme.sky
                iconSize: 17
                onClicked: mouse => mouse.button === Qt.RightButton
                    ? (Ui.pickerOpen = !Ui.pickerOpen)
                    : Quickshell.execDetached(["wofi", "--show", "drun"])
            }

            Workspaces {
                anchors.verticalCenter: parent.verticalCenter
                screenName: panel.modelData.name
            }

            WindowTitle {
                anchors.verticalCenter: parent.verticalCenter
            }
        }

        // ── center ──
        Clock {
            anchors.centerIn: parent
            bar: panel
        }

        // ── right ──
        Row {
            anchors.right: parent.right
            anchors.rightMargin: 14
            anchors.verticalCenter: parent.verticalCenter
            spacing: 18

            Media         { anchors.verticalCenter: parent.verticalCenter }
            Volume        { anchors.verticalCenter: parent.verticalCenter }
            Brightness    { anchors.verticalCenter: parent.verticalCenter }
            Memory        { anchors.verticalCenter: parent.verticalCenter }
            Cpu           { anchors.verticalCenter: parent.verticalCenter }
            Network       { anchors.verticalCenter: parent.verticalCenter }
            Battery       { anchors.verticalCenter: parent.verticalCenter }
            PowerProfile  { anchors.verticalCenter: parent.verticalCenter }
            Tray          { anchors.verticalCenter: parent.verticalCenter; bar: panel }
            Notifications { anchors.verticalCenter: parent.verticalCenter }

            Stat {
                anchors.verticalCenter: parent.verticalCenter
                icon: "󰐥"
                iconColor: Theme.red
                iconSize: 15
                onClicked: Ui.powerOpen = !Ui.powerOpen
            }
        }
    }
}
