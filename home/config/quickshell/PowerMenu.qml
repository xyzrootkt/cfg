import QtQuick
import Quickshell
import Quickshell.Wayland

// h/l or arrows, Enter, 1-5, Esc.
PanelWindow {
    id: root

    visible: Ui.powerOpen
    anchors {
        top: true
        bottom: true
        left: true
        right: true
    }
    exclusionMode: ExclusionMode.Ignore
    color: "transparent"

    WlrLayershell.namespace: "quickshell-power"
    WlrLayershell.layer: WlrLayer.Overlay
    WlrLayershell.keyboardFocus: WlrKeyboardFocus.Exclusive

    property int current: 0

    readonly property var actions: [
        { id: "lock",     icon: "󰌾",   label: "Lock",     color: Theme.sky },
        { id: "logout",   icon: "󰍃", label: "Logout",   color: Theme.lavender },
        { id: "suspend",  icon: "󰒲",  label: "Suspend",  color: Theme.mauve },
        { id: "reboot",   icon: "󰜉", label: "Reboot",   color: Theme.yellow },
        { id: "shutdown", icon: "󰐥",  label: "Shutdown", color: Theme.red }
    ]

    onVisibleChanged: if (visible) { current = 0; keys.forceActiveFocus(); }

    Rectangle {
        anchors.fill: parent
        color: Theme.scrim
        MouseArea { anchors.fill: parent; onClicked: Ui.powerOpen = false }
    }

    Row {
        anchors.centerIn: parent
        spacing: 18

        Repeater {
            model: root.actions

            delegate: Rectangle {
                id: btn
                required property var modelData
                required property int index
                readonly property bool sel: root.current === index

                width: 128
                height: 140
                radius: 14
                color: sel ? Theme.surface : Theme.base
                border.width: sel ? 2 : 1
                border.color: sel ? modelData.color : Theme.surface1
                scale: sel ? 1.06 : 1
                Behavior on scale { NumberAnimation { duration: 140; easing.type: Easing.OutCubic } }
                Behavior on color { ColorAnimation { duration: 120 } }

                Column {
                    anchors.centerIn: parent
                    spacing: 12

                    Text {
                        anchors.horizontalCenter: parent.horizontalCenter
                        text: btn.modelData.icon
                        color: btn.modelData.color
                        font.family: Theme.font
                        font.pixelSize: 40
                    }
                    Text {
                        anchors.horizontalCenter: parent.horizontalCenter
                        text: (btn.index + 1) + "  " + btn.modelData.label
                        color: btn.sel ? Theme.text : Theme.subtext
                        font.family: Theme.font
                        font.pixelSize: 13
                        font.bold: true
                    }
                }

                MouseArea {
                    anchors.fill: parent
                    hoverEnabled: true
                    cursorShape: Qt.PointingHandCursor
                    onEntered: root.current = btn.index
                    onClicked: Ui.power(btn.modelData.id)
                }
            }
        }
    }

    Item {
        id: keys
        focus: true
        Keys.onPressed: event => {
            const n = root.actions.length;
            if (event.key === Qt.Key_H || event.key === Qt.Key_Left) root.current = (root.current + n - 1) % n;
            else if (event.key === Qt.Key_L || event.key === Qt.Key_Right || event.key === Qt.Key_Tab) root.current = (root.current + 1) % n;
            else if (event.key === Qt.Key_Return || event.key === Qt.Key_Enter || event.key === Qt.Key_Space) Ui.power(root.actions[root.current].id);
            else if (event.key >= Qt.Key_1 && event.key <= Qt.Key_5) Ui.power(root.actions[event.key - Qt.Key_1].id);
            else if (event.key === Qt.Key_Escape || event.key === Qt.Key_Q) Ui.powerOpen = false;
            else return;
            event.accepted = true;
        }
    }
}
