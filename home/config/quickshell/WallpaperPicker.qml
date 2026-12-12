import QtQuick
import Qt.labs.folderlistmodel
import Quickshell
import Quickshell.Wayland

// Grid of ~/Pictures/Wallpapers. hjkl/arrows move, Enter applies,
// r = random, Esc closes. Mouse works too.
PanelWindow {
    id: root

    visible: Ui.pickerOpen
    anchors {
        top: true
        bottom: true
        left: true
        right: true
    }
    exclusionMode: ExclusionMode.Ignore
    color: "transparent"

    WlrLayershell.namespace: "quickshell-picker"
    WlrLayershell.layer: WlrLayer.Overlay
    WlrLayershell.keyboardFocus: WlrKeyboardFocus.Exclusive

    function apply(index) {
        if (index < 0 || index >= files.count) return;
        Ui.setWallpaper(files.get(index, "filePath"));
        Ui.pickerOpen = false;
    }

    onVisibleChanged: {
        if (!visible) return;
        for (let i = 0; i < files.count; i++) {
            if (files.get(i, "filePath") === Ui.currentWallpaper) { grid.currentIndex = i; break; }
        }
        grid.positionViewAtIndex(grid.currentIndex, GridView.Center);
        grid.forceActiveFocus();
    }

    FolderListModel {
        id: files
        folder: "file://" + Ui.wallpaperDir
        nameFilters: ["*.png", "*.jpg", "*.jpeg", "*.webp", "*.gif", "*.PNG", "*.JPG", "*.JPEG", "*.WEBP"]
        showDirs: false
        sortField: FolderListModel.Name
    }

    // dim background, click outside to close
    Rectangle {
        anchors.fill: parent
        color: Theme.scrim
        MouseArea {
            anchors.fill: parent
            onClicked: Ui.pickerOpen = false
        }
    }

    Rectangle {
        id: card
        anchors.centerIn: parent
        width: Math.min(parent.width - 120, 1180)
        height: Math.min(parent.height - 140, 680)
        radius: 12
        color: Theme.base
        border.color: Theme.surface1
        border.width: 1

        scale: Ui.pickerOpen ? 1 : 0.96
        Behavior on scale { NumberAnimation { duration: 180; easing.type: Easing.OutCubic } }

        MouseArea { anchors.fill: parent }  // swallow clicks

        // header
        Item {
            id: header
            anchors.top: parent.top
            anchors.left: parent.left
            anchors.right: parent.right
            anchors.margins: 22
            height: 28

            Row {
                anchors.left: parent.left
                anchors.verticalCenter: parent.verticalCenter
                spacing: 10

                Text {
                    text: "󰋩"
                    color: Theme.sky
                    font.family: Theme.font
                    font.pixelSize: 18
                    anchors.verticalCenter: parent.verticalCenter
                }
                Text {
                    text: "Wallpapers"
                    color: Theme.text
                    font.family: Theme.font
                    font.pixelSize: 16
                    font.bold: true
                    anchors.verticalCenter: parent.verticalCenter
                }
                Text {
                    text: files.count + " · " + (grid.currentIndex >= 0 && files.count > 0 ? files.get(grid.currentIndex, "fileName") : "")
                    color: Theme.overlay
                    font.family: Theme.font
                    font.pixelSize: 12
                    anchors.verticalCenter: parent.verticalCenter
                }
            }

            Row {
                anchors.right: parent.right
                anchors.verticalCenter: parent.verticalCenter
                spacing: 16

                Text {
                    text: "hjkl ↵ r esc"
                    color: Theme.surface1
                    font.family: Theme.font
                    font.pixelSize: 12
                    anchors.verticalCenter: parent.verticalCenter
                }

                Stat {
                    anchors.verticalCenter: parent.verticalCenter
                    icon: "󰒝"
                    iconColor: Theme.mauve
                    label: "random"
                    labelColor: Theme.mauve
                    onClicked: { Ui.randomWallpaper(); Ui.pickerOpen = false; }
                }

                Stat {
                    anchors.verticalCenter: parent.verticalCenter
                    icon: "󰉋"
                    iconColor: Theme.yellow
                    onClicked: { Quickshell.execDetached(["dolphin", Ui.wallpaperDir]); Ui.pickerOpen = false; }
                }
            }
        }

        GridView {
            id: grid
            anchors.top: header.bottom
            anchors.left: parent.left
            anchors.right: parent.right
            anchors.bottom: parent.bottom
            anchors.margins: 16
            anchors.topMargin: 12

            readonly property int cols: width > 900 ? 4 : 3
            cellWidth: Math.floor(width / cols)
            cellHeight: Math.floor(cellWidth * 0.62)
            clip: true
            focus: true
            model: files
            keyNavigationWraps: true
            boundsBehavior: Flickable.StopAtBounds
            highlightMoveDuration: 120

            delegate: Item {
                id: cell
                required property int index
                required property string filePath
                required property string fileName

                readonly property bool current: GridView.isCurrentItem
                readonly property bool active: filePath === Ui.currentWallpaper

                width: grid.cellWidth
                height: grid.cellHeight

                Rectangle {
                    id: frame
                    anchors.fill: parent
                    anchors.margins: 7
                    radius: 8
                    color: Theme.surface
                    border.width: cell.current ? 3 : cell.active ? 2 : 0
                    border.color: cell.current ? Theme.sky : Theme.green
                    scale: cell.current ? 1.0 : 0.96
                    Behavior on scale { NumberAnimation { duration: 140 } }

                    Image {
                        anchors.fill: parent
                        anchors.margins: cell.current ? 4 : 3
                        source: "file://" + cell.filePath
                        sourceSize.width: 420
                        fillMode: Image.PreserveAspectCrop
                        asynchronous: true
                        cache: true
                        opacity: status === Image.Ready ? 1 : 0
                        Behavior on opacity { NumberAnimation { duration: 200 } }
                    }

                    Rectangle {
                        visible: cell.active
                        anchors.right: parent.right
                        anchors.top: parent.top
                        anchors.margins: 10
                        width: 10
                        height: 10
                        radius: 5
                        color: Theme.green
                    }
                }

                MouseArea {
                    anchors.fill: parent
                    hoverEnabled: true
                    cursorShape: Qt.PointingHandCursor
                    onEntered: grid.currentIndex = cell.index
                    onClicked: root.apply(cell.index)
                }
            }

            Keys.onPressed: event => {
                switch (event.key) {
                case Qt.Key_H: case Qt.Key_Left:  grid.moveCurrentIndexLeft(); break;
                case Qt.Key_L: case Qt.Key_Right: grid.moveCurrentIndexRight(); break;
                case Qt.Key_K: case Qt.Key_Up:    grid.moveCurrentIndexUp(); break;
                case Qt.Key_J: case Qt.Key_Down:  grid.moveCurrentIndexDown(); break;
                case Qt.Key_Return: case Qt.Key_Enter: case Qt.Key_Space:
                    root.apply(grid.currentIndex); break;
                case Qt.Key_R:
                    if (files.count > 0) root.apply(Math.floor(Math.random() * files.count));
                    break;
                case Qt.Key_Escape: case Qt.Key_Q:
                    Ui.pickerOpen = false; break;
                default:
                    return;
                }
                event.accepted = true;
            }
        }

        Text {
            anchors.centerIn: parent
            visible: files.count === 0
            horizontalAlignment: Text.AlignHCenter
            text: "No images in\n" + Ui.wallpaperDir
            color: Theme.overlay
            font.family: Theme.font
            font.pixelSize: 14
        }
    }
}
