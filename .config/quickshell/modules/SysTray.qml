import QtQuick
import Quickshell
import Quickshell.Services.SystemTray
import Quickshell.Widgets
import qs.config
import qs.components

Row {
    id: root

    property bool shown: SystemTray.items.values.length > 0
    property var activeItem: null

    spacing: Theme.traySpacing
    rightPadding: 8

    function openMenu(item, anchor) {
        menu.visible = false;
        activeItem = item;
        menu.target = anchor;
        menu.visible = true;
    }

    Repeater {
        model: SystemTray.items

        MouseArea {
            id: item
            required property SystemTrayItem modelData

            implicitWidth: Theme.iconSize
            implicitHeight: Theme.iconSize
            acceptedButtons: Qt.LeftButton | Qt.RightButton | Qt.MiddleButton

            IconImage {
                anchors.fill: parent
                source: item.modelData.icon
            }

            onClicked: mouse => {
                if (mouse.button === Qt.MiddleButton) {
                    item.modelData.secondaryActivate();
                } else if (mouse.button === Qt.LeftButton && !item.modelData.onlyMenu) {
                    item.modelData.activate();
                } else if (item.modelData.hasMenu) {
                    root.openMenu(item.modelData, item);
                }
            }
        }
    }

    MenuPopup {
        id: menu
        target: root
        alignRight: true
        implicitWidth: 270

        Flickable {
            width: parent.width
            height: Math.min(contentHeight, 560)
            contentHeight: list.item ? list.item.implicitHeight : 0
            boundsBehavior: Flickable.StopAtBounds
            clip: true

            Loader {
                id: list
                width: parent.width
                active: menu.visible && root.activeItem !== null

                sourceComponent: TrayMenuList {
                    width: list.width
                    handle: root.activeItem.menu
                    onDone: menu.visible = false
                }
            }
        }
    }
}
