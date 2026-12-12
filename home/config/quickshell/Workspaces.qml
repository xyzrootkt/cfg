import QtQuick

// Workspaces as little bars: long = active, short = has windows,
// thin line = empty.
Row {
    id: root

    required property string screenName

    spacing: 4

    readonly property var list: {
        const own = Niri.workspaces.filter(w => w.output === root.screenName);
        return own.length > 0 ? own : Niri.workspaces;
    }

    Repeater {
        model: root.list

        delegate: Item {
            id: ws
            required property var modelData

            readonly property bool active: modelData.is_active
            readonly property bool occupied: (Niri.occupied[modelData.id] || 0) > 0

            width: active ? 34 : 14
            height: 10
            anchors.verticalCenter: parent.verticalCenter

            Behavior on width { NumberAnimation { duration: 220; easing.type: Easing.OutBack } }

            Rectangle {
                anchors.left: parent.left
                anchors.right: parent.right
                anchors.bottom: parent.bottom
                height: ws.active || ws.occupied ? 10 : 4
                radius: 2
                color: ws.modelData.is_urgent ? Theme.red
                     : area.containsMouse ? Theme.lavender
                     : ws.active ? Theme.sky
                     : ws.occupied ? Theme.skyDim
                     : Theme.skyFaint

                Behavior on color { ColorAnimation { duration: 150 } }
                Behavior on height { NumberAnimation { duration: 150 } }
            }

            MouseArea {
                id: area
                anchors.fill: parent
                anchors.margins: -5
                hoverEnabled: true
                cursorShape: Qt.PointingHandCursor
                onClicked: Niri.focusWorkspace(ws.modelData)
                onWheel: wheel => Niri.focusRelative(wheel.angleDelta.y < 0)
            }
        }
    }
}
