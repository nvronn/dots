import QtQuick
import qs.components
import qs.services

BarButton {
    shown: Audio.ready

    onClicked: Audio.toggleMute()
    onScrolled: delta => {
        if (delta !== 0)
            Audio.step(Math.sign(delta));
    }

    SvgIcon {
        anchors.verticalCenter: parent.verticalCenter
        name: Audio.icon
    }
}
