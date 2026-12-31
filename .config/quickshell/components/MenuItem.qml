import QtQuick
import qs.config

Rectangle {
    id: root

    property string label
    signal triggered

    width: parent ? parent.width : 0
    height: Theme.menuItemHeight
    radius: Theme.radius
    color: area.containsMouse ? Theme.accent : "transparent"

    BarText {
        anchors.verticalCenter: parent.verticalCenter
        x: 9
        text: root.label
    }

    MouseArea {
        id: area
        anchors.fill: parent
        hoverEnabled: true
        onClicked: root.triggered()
    }
}
