import QtQuick
import qs.config
import qs.components
import Quickshell.Services.Mpris

BarButton {
    id: root

    readonly property var player: Mpris.players.values.find(p => p.isPlaying) ?? Mpris.players.values[0] ?? null

    shown: player !== null && player.trackTitle !== ""

    onClicked: if (player && player.canTogglePlaying)
        player.togglePlaying()

    SvgIcon {
        anchors.verticalCenter: parent.verticalCenter
        name: root.player && root.player.isPlaying ? "media-pause" : "media-play"
        size: Theme.iconSizeSmall
    }

    BarText {
        anchors.verticalCenter: parent.verticalCenter
        width: Math.min(implicitWidth, Config.mediaMaxWidth)
        elide: Text.ElideRight
        text: root.player ? root.player.trackTitle : ""
    }
}
