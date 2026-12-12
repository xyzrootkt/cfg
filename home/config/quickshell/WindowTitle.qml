import QtQuick

Text {
    readonly property string full: Niri.focusedTitle
    visible: full !== ""
    text: full.length > 48 ? full.slice(0, 47) + "…" : full
    color: Theme.subtext
    font.family: Theme.font
    font.pixelSize: 12
}
