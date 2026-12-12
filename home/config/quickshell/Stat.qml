import QtQuick

// Icon + label pair used by most bar modules, with a hover pill.
Item {
    id: root

    property string icon
    property color iconColor: Theme.text
    property string label
    property color labelColor: Theme.text
    property int iconSize: 14
    property bool interactive: true
    readonly property bool hovered: mouse.containsMouse

    signal clicked(var mouse)
    signal scrolled(var wheel)

    implicitWidth: row.implicitWidth
    implicitHeight: 20

    Rectangle {
        anchors.fill: parent
        anchors.leftMargin: -7
        anchors.rightMargin: -7
        anchors.topMargin: -3
        anchors.bottomMargin: -3
        radius: 6
        color: root.interactive && root.hovered ? Theme.hover : "transparent"
        Behavior on color { ColorAnimation { duration: 120 } }
    }

    Row {
        id: row
        anchors.verticalCenter: parent.verticalCenter
        spacing: 6

        Text {
            anchors.verticalCenter: parent.verticalCenter
            visible: root.icon !== ""
            text: root.icon
            color: root.iconColor
            font.family: Theme.font
            font.pixelSize: root.iconSize
        }

        Text {
            anchors.verticalCenter: parent.verticalCenter
            visible: root.label !== ""
            text: root.label
            color: root.labelColor
            font.family: Theme.font
            font.pixelSize: 13
            font.bold: true
        }
    }

    MouseArea {
        id: mouse
        anchors.fill: parent
        anchors.margins: -5
        hoverEnabled: true
        enabled: root.interactive
        acceptedButtons: Qt.LeftButton | Qt.RightButton | Qt.MiddleButton
        cursorShape: Qt.PointingHandCursor
        onClicked: m => root.clicked(m)
        onWheel: w => root.scrolled(w)
    }
}
