import QtQuick
import Quickshell
import Quickshell.Wayland
import Quickshell.Widgets
import Quickshell.Services.Notifications
import qs.config
import qs.components

Scope {
    id: root

    NotificationServer {
        id: server
        bodySupported: true
        actionsSupported: true
        imageSupported: true
        onNotification: n => n.tracked = true
    }

    PanelWindow {
        visible: server.trackedNotifications.values.length > 0
        WlrLayershell.layer: WlrLayer.Overlay
        WlrLayershell.namespace: "notifications"
        exclusiveZone: 0

        anchors {
            top: true
            right: true
        }
        margins {
            top: 8
            right: 10
        }

        implicitWidth: 360
        implicitHeight: Math.max(1, column.height)
        color: "transparent"

        Column {
            id: column
            width: parent.width
            spacing: 8

            Repeater {
                model: server.trackedNotifications

                delegate: Rectangle {
                    id: card
                    required property var modelData
                    readonly property string appIcon: modelData.appIcon
                    readonly property string iconSource: modelData.image !== "" ? modelData.image
                        : appIcon.startsWith("/") || appIcon.startsWith("file:") ? appIcon
                        : Quickshell.iconPath(appIcon, "dialog-information")

                    width: column.width
                    height: Math.max(60, content.height + 24)
                    radius: 12
                    color: Theme.popupBg
                    border.width: 1
                    border.color: modelData.urgency === NotificationUrgency.Critical ? "#ff453a" : Theme.border

                    HoverHandler {
                        id: hover
                    }

                    Timer {
                        interval: 5000
                        running: !hover.hovered && card.modelData.urgency !== NotificationUrgency.Critical
                        onTriggered: card.modelData.expire()
                    }

                    // left click runs the default action, right click dismisses
                    MouseArea {
                        anchors.fill: parent
                        acceptedButtons: Qt.LeftButton | Qt.RightButton
                        onClicked: mouse => {
                            const def = card.modelData.actions.find(a => a.identifier === "default");
                            if (mouse.button === Qt.LeftButton && def)
                                def.invoke();
                            else
                                card.modelData.dismiss();
                        }
                    }

                    IconImage {
                        x: 12
                        y: 14
                        implicitSize: 32
                        source: card.iconSource
                    }

                    Column {
                        id: content
                        x: 56
                        y: 12
                        width: parent.width - x - 14
                        spacing: 4

                        BarText {
                            width: parent.width
                            text: card.modelData.summary
                            textFormat: Text.PlainText
                            elide: Text.ElideRight
                            font.bold: true
                        }

                        BarText {
                            width: parent.width
                            visible: text !== ""
                            text: card.modelData.body
                            textFormat: Text.PlainText
                            wrapMode: Text.Wrap
                            maximumLineCount: 4
                            elide: Text.ElideRight
                            color: Theme.fgMuted
                        }

                        Row {
                            spacing: 6

                            Repeater {
                                model: card.modelData.actions.filter(a => a.identifier !== "default")

                                delegate: Rectangle {
                                    id: button
                                    required property var modelData

                                    width: label.implicitWidth + 20
                                    height: 26
                                    radius: 8
                                    color: Theme.hoverBg

                                    BarText {
                                        id: label
                                        anchors.centerIn: parent
                                        text: button.modelData.text
                                    }

                                    MouseArea {
                                        anchors.fill: parent
                                        onClicked: button.modelData.invoke()
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
    }
}
