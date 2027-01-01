import QtQuick
import qs.config
import qs.components
import Quickshell
import QtQuick.Effects
import Quickshell.Services.UPower

BarButton {
    id: root

    readonly property var battery: UPower.displayDevice
    readonly property int percentage: Math.round(battery.percentage * 100)
    readonly property bool plugged: !UPower.onBattery
    property int notified: 0 // 0 none, 1 low, 2 critical

    shown: battery.ready && battery.isLaptopBattery

    function check() {
        if (!shown)
            return;
        if (plugged || percentage > Config.batteryLow) {
            notified = 0;
            return;
        }
        const level = percentage <= Config.batteryCritical ? 2 : 1;
        if (level > notified) {
            notified = level;
            Quickshell.execDetached(["notify-send", "-u", level === 2 ? "critical" : "normal", "-a", "Battery", level === 2 ? "Battery Critical" : "Battery Low", "Battery is at " + percentage + "%"]);
        }
    }

    onPercentageChanged: check()
    onPluggedChanged: check()
    onShownChanged: check()

    BarText {
        anchors.verticalCenter: parent.verticalCenter
        text: root.percentage + "%"
        font.pixelSize: Theme.fontSizeSmall
    }

    Item {
        anchors.verticalCenter: parent.verticalCenter
        width: 27
        height: 13

        Rectangle {
            id: body
            width: 24
            height: 13
            radius: 4
            color: "transparent"
            border.width: 1
            border.color: Theme.outline

            Rectangle {
                x: 2
                y: 2
                height: 9
                width: Math.max(2, 20 * Math.min(100, root.percentage) / 100)
                radius: 2
                color: root.plugged ? Theme.success : root.percentage <= Config.batteryCritical ? Theme.critical : Theme.fg
            }
        }

        Rectangle {
            x: 25
            anchors.verticalCenter: parent.verticalCenter
            width: 2
            height: 5
            radius: 1
            color: Theme.outline
        }

        // last, so it draws on top of the battery
        SvgIcon {
            anchors.centerIn: body
            visible: root.plugged
            name: "bolt"
            size: 14

            layer.enabled: true
            layer.effect: MultiEffect {
                shadowEnabled: true
                shadowColor: "black"
                shadowBlur: 0.2
                shadowHorizontalOffset: 0
                shadowVerticalOffset: 0
            }
        }
    }
}
