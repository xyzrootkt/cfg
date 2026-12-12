import QtQuick
import Quickshell
import Quickshell.Services.SystemTray

Row {
    id: root

    required property var bar

    spacing: 8

    Repeater {
        model: SystemTray.items

        delegate: Item {
            id: item
            required property var modelData

            width: 16
            height: 16
            anchors.verticalCenter: parent.verticalCenter

            Image {
                anchors.fill: parent
                source: item.modelData.icon
                sourceSize.width: 16
                sourceSize.height: 16
                smooth: true
            }

            MouseArea {
                anchors.fill: parent
                acceptedButtons: Qt.LeftButton | Qt.RightButton | Qt.MiddleButton
                cursorShape: Qt.PointingHandCursor
                onClicked: mouse => {
                    const t = item.modelData;
                    if (mouse.button === Qt.LeftButton && !t.onlyMenu) {
                        t.activate();
                    } else if (mouse.button === Qt.MiddleButton) {
                        t.secondaryActivate();
                    } else if (t.hasMenu) {
                        const p = item.mapToItem(null, 0, item.height + 10);
                        t.display(root.bar, p.x, p.y);
                    }
                }
            }
        }
    }
}
