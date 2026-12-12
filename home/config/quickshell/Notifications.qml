import QtQuick

// swaync: click = panel, right click = do not disturb.
Stat {
    icon: Notifs.dnd ? "󰂛" : Notifs.count > 0 ? "󱅫" : "󰂚"
    iconColor: Notifs.dnd ? Theme.overlay : Notifs.count > 0 ? Theme.mauve : Theme.text
    label: Notifs.count > 0 && !Notifs.dnd ? String(Notifs.count) : ""
    labelColor: Theme.mauve

    onClicked: mouse => mouse.button === Qt.RightButton ? Notifs.toggleDnd() : Notifs.togglePanel()
}
