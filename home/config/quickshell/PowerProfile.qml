import QtQuick
import Quickshell.Services.UPower

// power-profiles-daemon: click = next profile, right click = previous.
Stat {
    id: root

    readonly property var order: PowerProfiles.hasPerformanceProfile
        ? [PowerProfile.PowerSaver, PowerProfile.Balanced, PowerProfile.Performance]
        : [PowerProfile.PowerSaver, PowerProfile.Balanced]
    readonly property int current: PowerProfiles.profile

    icon: current === PowerProfile.PowerSaver ? "󰾆"
        : current === PowerProfile.Performance ? "󰓅"
        : "󰾅"
    iconColor: current === PowerProfile.PowerSaver ? Theme.green
             : current === PowerProfile.Performance ? Theme.red
             : Theme.subtext

    function step(dir) {
        const i = order.indexOf(current);
        PowerProfiles.profile = order[(i + dir + order.length) % order.length];
    }

    onClicked: mouse => step(mouse.button === Qt.RightButton ? -1 : 1)
    onScrolled: wheel => step(wheel.angleDelta.y > 0 ? 1 : -1)
}
