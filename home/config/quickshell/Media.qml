import QtQuick
import Quickshell.Services.Mpris

// Now playing (any MPRIS player). Click = play/pause, right = next, scroll = skip.
Stat {
    id: root

    readonly property var players: Array.from(Mpris.players.values)
    readonly property var player: players.find(p => p.isPlaying) ?? players[0] ?? null
    readonly property string song: {
        if (!player) return "";
        const t = player.trackTitle || "";
        const a = player.trackArtist || "";
        const s = a !== "" ? a + " – " + t : t;
        return s.length > 32 ? s.slice(0, 31) + "…" : s;
    }

    visible: player !== null && song !== ""
    icon: player && player.isPlaying ? "󰎈" : "󰏤"
    iconColor: Theme.pink
    label: song
    labelColor: Theme.subtext

    onClicked: mouse => {
        if (!player) return;
        if (mouse.button === Qt.RightButton) player.next();
        else if (mouse.button === Qt.MiddleButton) player.previous();
        else player.togglePlaying();
    }
    onScrolled: wheel => {
        if (!player) return;
        if (wheel.angleDelta.y > 0) player.previous(); else player.next();
    }
}
