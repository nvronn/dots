import QtQuick
import Quickshell
import Quickshell.Widgets
import qs.config
import qs.components

// One level of a tray menu. Submenus expand inline by loading this file again.
Column {
    id: root

    required property var handle
    property int indent: 0

    signal done

    QsMenuOpener {
        id: opener
        menu: root.handle
    }

    Repeater {
        model: opener.children

        Column {
            id: entry
            required property var modelData
            property bool expanded: false

            width: root.width

            MenuSeparator {
                visible: entry.modelData.isSeparator
            }

            Rectangle {
                visible: !entry.modelData.isSeparator
                width: parent.width
                height: Theme.menuItemHeight
                radius: Theme.radius
                color: area.containsMouse && entry.modelData.enabled ? Theme.accent : "transparent"

                BarText {
                    x: 6 + root.indent
                    anchors.verticalCenter: parent.verticalCenter
                    visible: entry.modelData.buttonType !== QsMenuButtonType.None && entry.modelData.checkState === Qt.Checked
                    text: "\u2713"
                }

                IconImage {
                    id: icon
                    x: 22 + root.indent
                    anchors.verticalCenter: parent.verticalCenter
                    visible: entry.modelData.icon !== ""
                    implicitSize: Theme.iconSize
                    source: entry.modelData.icon
                }

                BarText {
                    x: 22 + root.indent + (icon.visible ? Theme.iconSize + 6 : 0)
                    width: parent.width - x - 22
                    anchors.verticalCenter: parent.verticalCenter
                    elide: Text.ElideRight
                    text: entry.modelData.text
                    color: entry.modelData.enabled ? Theme.fg : Theme.fgMuted
                }

                BarText {
                    anchors.right: parent.right
                    anchors.rightMargin: 9
                    anchors.verticalCenter: parent.verticalCenter
                    visible: entry.modelData.hasChildren
                    text: entry.expanded ? "\u2304" : "\u203a"
                }

                MouseArea {
                    id: area
                    anchors.fill: parent
                    hoverEnabled: true
                    enabled: entry.modelData.enabled
                    onClicked: {
                        if (entry.modelData.hasChildren) {
                            entry.expanded = !entry.expanded;
                        } else {
                            entry.modelData.triggered();
                            root.done();
                        }
                    }
                }
            }

            Loader {
                id: submenu
                width: parent.width
                visible: entry.expanded
                active: entry.expanded

                onActiveChanged: {
                    if (active)
                        setSource(Qt.resolvedUrl("TrayMenuList.qml"), {
                            handle: entry.modelData,
                            indent: root.indent + 12,
                            width: entry.width
                        });
                }

                Connections {
                    target: submenu.item

                    function onDone() {
                        root.done();
                    }
                }
            }
        }
    }
}
