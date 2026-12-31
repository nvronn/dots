import QtQuick
import Quickshell
import qs.config
import qs.components

BarButton {
    id: root

    active: menu.visible
    onClicked: menu.visible = !menu.visible

    SvgIcon {
        anchors.verticalCenter: parent.verticalCenter
        name: "logo"
    }

    MenuPopup {
        id: menu
        target: root

        Repeater {
            model: Config.powerMenu

            Column {
                id: entry
                required property var modelData
                width: parent ? parent.width : 0

                MenuSeparator {
                    visible: entry.modelData.separator ?? false
                }

                MenuItem {
                    label: entry.modelData.label
                    onTriggered: {
                        menu.visible = false;
                        Quickshell.execDetached(entry.modelData.command);
                    }
                }
            }
        }
    }
}
