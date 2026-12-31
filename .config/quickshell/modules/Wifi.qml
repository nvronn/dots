import QtQuick
import qs.config
import qs.components
import Quickshell.Networking

BarButton {
    id: root

    readonly property var device: Networking.devices.values.find(d => d.type === DeviceType.Wifi) ?? null
    readonly property var network: device?.networks?.values.find(n => n.connected) ?? null
    readonly property real strength: network?.signalStrength ?? 0

    active: menu.visible
    onClicked: menu.visible = !menu.visible

    SvgIcon {
        anchors.verticalCenter: parent.verticalCenter
        name: !Networking.wifiEnabled || !root.network ? "wifi-off" : root.strength > 0.66 ? "wifi-high" : root.strength > 0.33 ? "wifi-medium" : "wifi-low"
    }

    MenuPopup {
        id: menu
        target: root
        alignRight: true

        Item {
            width: parent.width
            height: Theme.menuItemHeight

            BarText {
                x: 9
                width: parent.width - 18
                anchors.verticalCenter: parent.verticalCenter
                elide: Text.ElideRight
                color: Theme.fgMuted
                text: !Networking.wifiEnabled ? "Wi-Fi is off" : root.network ? root.network.name : "Not connected"
            }
        }

        MenuSeparator {}

        MenuItem {
            label: Networking.wifiEnabled ? "Turn Wi-Fi Off" : "Turn Wi-Fi On"
            onTriggered: {
                Networking.wifiEnabled = !Networking.wifiEnabled;
                menu.visible = false;
            }
        }
    }
}
