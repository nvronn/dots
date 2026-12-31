import QtQuick
import qs.config
import qs.components
import Quickshell

BarButton {
    SystemClock {
        id: clock
        precision: SystemClock.Minutes
    }

    BarText {
        anchors.verticalCenter: parent.verticalCenter
        text: Qt.formatDateTime(clock.date, Config.clockFormat)
    }
}
