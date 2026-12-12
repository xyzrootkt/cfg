import QtQuick
import Quickshell.Services.UPower

Stat {
    id: root

    readonly property var dev: UPower.displayDevice
    readonly property int pct: dev.energyCapacity > 0 ? Math.round(100 * dev.energy / dev.energyCapacity) : 0
    readonly property bool charging: dev.state === UPowerDeviceState.Charging
                                  || dev.state === UPowerDeviceState.FullyCharged
    readonly property var icons: ["󰂎","󰁺","󰁻","󰁼","󰁽","󰁾","󰁿","󰂀","󰂁","󰂂"]
    readonly property bool low: pct <= 15 && !charging

    // Hidden on machines without a battery.
    visible: dev.ready && dev.energyCapacity > 0
    interactive: false

    icon: charging ? "󰂄" : icons[Math.min(9, Math.floor(pct / 10))]
    iconColor: charging ? Theme.green : low ? Theme.red : Theme.yellow
    label: pct + "%"
    labelColor: low ? Theme.red : Theme.yellow

    // Pulse when low.
    SequentialAnimation on opacity {
        running: root.low
        loops: Animation.Infinite
        NumberAnimation { to: 0.35; duration: 600 }
        NumberAnimation { to: 1; duration: 600 }
        onRunningChanged: if (!running) root.opacity = 1
    }
}
