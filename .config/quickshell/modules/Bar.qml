import QtQuick
import Quickshell
import Quickshell.Io
import qs.config

Scope {
    id: root

    property bool barVisible: true

    IpcHandler {
        target: "bar"

        function toggle(): void {
            root.barVisible = !root.barVisible;
        }
    }

    Variants {
        model: Quickshell.screens

        PanelWindow {
            id: window
            required property var modelData

            screen: modelData
            visible: root.barVisible
            implicitHeight: Theme.barHeight
            color: Theme.barBg

            anchors {
                top: true
                left: true
                right: true
            }

            ModuleRow {
                anchors.left: parent.left
                anchors.leftMargin: Theme.barPadding
                anchors.verticalCenter: parent.verticalCenter
                names: Config.leftModules
                outputName: window.modelData.name
            }

            ModuleRow {
                anchors.centerIn: parent
                names: Config.centerModules
                outputName: window.modelData.name
            }

            ModuleRow {
                anchors.right: parent.right
                anchors.rightMargin: Theme.barPadding
                anchors.verticalCenter: parent.verticalCenter
                names: Config.rightModules
                outputName: window.modelData.name
            }
        }
    }
}
