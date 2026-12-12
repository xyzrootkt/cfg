import QtQuick
import Quickshell

Stat {
    id: root

    required property var bar
    property bool open: false

    SystemClock {
        id: clock
        precision: SystemClock.Minutes
    }

    label: Qt.formatDateTime(clock.date, "hh:mm") + "    " + Qt.formatDateTime(clock.date, "ddd MMM dd")
    onClicked: open = !open

    PopupWindow {
        anchor.window: root.bar
        anchor.rect.x: root.bar.width / 2 - implicitWidth / 2
        anchor.rect.y: root.bar.height + 8
        implicitWidth: card.implicitWidth
        implicitHeight: card.implicitHeight
        visible: root.open
        color: "transparent"

        Rectangle {
            id: card
            implicitWidth: cal.implicitWidth + 32
            implicitHeight: cal.implicitHeight + 32
            radius: 10
            color: Theme.base
            border.color: Theme.surface1
            border.width: 1

            Calendar {
                id: cal
                anchors.centerIn: parent
            }
        }
    }
}
