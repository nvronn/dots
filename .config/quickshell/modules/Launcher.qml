import QtQuick
import Quickshell
import Quickshell.Io
import Quickshell.Wayland
import Quickshell.Widgets
import qs.config
import qs.components

Scope {
    id: root

    property bool open: false

    IpcHandler {
        target: "launcher"
        function toggle(): void {
            root.open = !root.open;
        }
    }

    function search(query) {
        const q = query.trim().toLowerCase();
        return DesktopEntries.applications.values
            .filter(a => !a.noDisplay && [a.name, a.genericName, ...a.keywords].join(" ").toLowerCase().includes(q))
            .sort((a, b) => b.name.toLowerCase().startsWith(q) - a.name.toLowerCase().startsWith(q) || a.name.localeCompare(b.name));
    }

    function launch(app) {
        if (!app)
            return;
        if (app.runInTerminal)
            Quickshell.execDetached([...Config.terminal, ...app.command]);
        else
            app.execute();
        open = false;
    }

    LazyLoader {
        active: root.open

        PanelWindow {
            WlrLayershell.layer: WlrLayer.Overlay
            WlrLayershell.keyboardFocus: WlrKeyboardFocus.Exclusive
            exclusionMode: ExclusionMode.Ignore
            color: "#40000000"

            anchors {
                top: true
                bottom: true
                left: true
                right: true
            }

            MouseArea {
                anchors.fill: parent
                onClicked: root.open = false
            }

            Rectangle {
                anchors.horizontalCenter: parent.horizontalCenter
                y: parent.height * 0.2
                width: 560
                height: 420
                radius: 8
                color: Theme.popupBg
                border.color: Theme.border

                MouseArea {
                    anchors.fill: parent // stops clicks closing the launcher
                }

                TextInput {
                    id: input
                    x: 20
                    y: 16
                    width: parent.width - 40
                    color: Theme.fg
                    font.family: Theme.fontFamily
                    font.pixelSize: 22
                    clip: true
                    focus: true

                    Component.onCompleted: forceActiveFocus()
                    onTextChanged: list.currentIndex = 0
                    onAccepted: root.launch(list.model[list.currentIndex])
                    Keys.onUpPressed: list.decrementCurrentIndex()
                    Keys.onDownPressed: list.incrementCurrentIndex()
                    Keys.onEscapePressed: root.open = false

                    BarText {
                        visible: input.text === ""
                        text: "Search apps"
                        color: Theme.fgMuted
                        font.pixelSize: 22
                    }
                }

                Rectangle {
                    y: 56
                    width: parent.width
                    height: 1
                    color: Theme.border
                }

                ListView {
                    id: list
                    x: 8
                    y: 64
                    width: parent.width - 16
                    height: parent.height - 72
                    clip: true
                    model: root.search(input.text)
                    highlightMoveDuration: 0

                    delegate: Rectangle {
                        id: row
                        required property var modelData
                        required property int index

                        width: list.width
                        height: 40
                        radius: 8
                        color: ListView.isCurrentItem ? Theme.accent : "transparent"

                        IconImage {
                            x: 10
                            anchors.verticalCenter: parent.verticalCenter
                            implicitSize: 26
                            source: Quickshell.iconPath(row.modelData.icon, "application-x-executable")
                        }

                        BarText {
                            x: 48
                            width: parent.width - 58
                            anchors.verticalCenter: parent.verticalCenter
                            elide: Text.ElideRight
                            text: row.modelData.name
                            font.pixelSize: 15
                        }

                        MouseArea {
                            anchors.fill: parent
                            hoverEnabled: true
                            onPositionChanged: list.currentIndex = row.index
                            onClicked: root.launch(row.modelData)
                        }
                    }
                }
            }
        }
    }
}
