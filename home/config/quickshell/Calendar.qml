import QtQuick

// Month view, Monday first. Scroll = change month, click title = today.
Column {
    id: root

    property int offset: 0
    readonly property date today: new Date()
    readonly property date shown: new Date(today.getFullYear(), today.getMonth() + offset, 1)

    spacing: 8

    Item {
        width: grid.width
        height: 24

        Text {
            anchors.left: parent.left
            anchors.verticalCenter: parent.verticalCenter
            text: "󰅁"
            color: Theme.overlay
            font.family: Theme.font
            font.pixelSize: 16
            MouseArea { anchors.fill: parent; anchors.margins: -6; cursorShape: Qt.PointingHandCursor; onClicked: root.offset-- }
        }

        Text {
            anchors.centerIn: parent
            text: Qt.formatDate(root.shown, "MMMM yyyy")
            color: Theme.mauve
            font.family: Theme.font
            font.pixelSize: 14
            font.bold: true
            MouseArea { anchors.fill: parent; cursorShape: Qt.PointingHandCursor; onClicked: root.offset = 0 }
        }

        Text {
            anchors.right: parent.right
            anchors.verticalCenter: parent.verticalCenter
            text: "󰅂"
            color: Theme.overlay
            font.family: Theme.font
            font.pixelSize: 16
            MouseArea { anchors.fill: parent; anchors.margins: -6; cursorShape: Qt.PointingHandCursor; onClicked: root.offset++ }
        }
    }

    Grid {
        id: grid
        columns: 7
        spacing: 2

        Repeater {
            model: 7
            delegate: Text {
                required property int index
                width: 34
                height: 22
                horizontalAlignment: Text.AlignHCenter
                text: Qt.locale().dayName((index + 1) % 7, Locale.ShortFormat).slice(0, 2)
                color: index >= 5 ? Theme.red : Theme.sky
                font.family: Theme.font
                font.pixelSize: 12
                font.bold: true
            }
        }

        Repeater {
            model: 42
            delegate: Rectangle {
                required property int index
                readonly property int lead: (root.shown.getDay() + 6) % 7
                readonly property date day: new Date(root.shown.getFullYear(), root.shown.getMonth(), 1 - lead + index)
                readonly property bool inMonth: day.getMonth() === root.shown.getMonth()
                readonly property bool isToday: day.toDateString() === root.today.toDateString()

                width: 34
                height: 28
                radius: 6
                color: isToday ? Theme.sky : "transparent"

                Text {
                    anchors.centerIn: parent
                    text: parent.day.getDate()
                    color: parent.isToday ? "#11111b" : parent.inMonth ? Theme.text : Theme.surface1
                    font.family: Theme.font
                    font.pixelSize: 12
                    font.bold: parent.isToday
                }
            }
        }
    }

    WheelHandler {
        onWheel: event => root.offset += event.angleDelta.y > 0 ? -1 : 1
    }
}
