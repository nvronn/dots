import QtQuick
import qs.config
import qs.components
import qs.services

Row {
    id: root

    required property string outputName
    property bool shown: true

    spacing: Theme.spacing

    Repeater {
        model: Niri.workspaces.filter(w => w.output === root.outputName).sort((a, b) => a.idx - b.idx)

        Rectangle {
            id: ws
            required property var modelData

            width: Math.max(20, label.implicitWidth + 12)
            height: 18
            radius: Theme.radius
            color: modelData.is_urgent ? Theme.critical : modelData.is_active ? Theme.activeBg : area.containsMouse ? Theme.hoverBg : "transparent"

            BarText {
                id: label
                anchors.centerIn: parent
                text: ws.modelData.name || ws.modelData.idx
                color: ws.modelData.is_active || ws.modelData.is_urgent ? Theme.fg : Theme.fgMuted
                font.pixelSize: Theme.fontSizeSmall
            }

            MouseArea {
                id: area
                anchors.fill: parent
                hoverEnabled: true
                onClicked: Niri.focusWorkspace(root.outputName, ws.modelData.idx)
            }
        }
    }
}
