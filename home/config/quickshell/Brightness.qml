import QtQuick

Stat {
    readonly property int p: Backlight.percent

    visible: Backlight.available
    icon: p < 34 ? "󰃞" : p < 67 ? "󰃟" : "󰃠"
    iconColor: Theme.peach
    label: p + "%"
    labelColor: Theme.peach

    onScrolled: wheel => Backlight.change(wheel.angleDelta.y > 0 ? 5 : -5)
}
