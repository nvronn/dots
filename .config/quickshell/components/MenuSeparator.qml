import QtQuick
import qs.config

Item {
    width: parent ? parent.width : 0
    height: 9

    Rectangle {
        anchors.centerIn: parent
        width: parent.width - 18
        height: 1
        color: Theme.border
    }
}
