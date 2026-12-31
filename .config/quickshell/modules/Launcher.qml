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
        const rank = a => a.name.toLowerCase().startsWith(q) ? 0 : 1;

        return DesktopEntries.applications.values
            .filter(a => !a.noDisplay && [a.name, a.genericName, ...a.keywords].join(" ").toLowerCase().includes(q))
            .sort((a, b) => rank(a) - rank(b) || a.name.localeCompare(b.name));
    }

    function launch(entry) {
        if (!entry)
            return;
        if (entry.runInTerminal)
            Quickshell.execDetached({
                command: ["kitty", "-e", ...entry.command],
                workingDirectory: entry.workingDirectory
            });
        else
            entry.execute();
        root.open = false;
    }

    LazyLoader {
        active: root.open

        PanelWindow {
            WlrLayershell.layer: WlrLayer.Overlay
            WlrLayershell.keyboardFocus: WlrKeyboardFocus.Exclusive
            WlrLayershell.namespace: "launcher"
            exclusiveZone: 0

            implicitWidth: 560
            implicitHeight: 420
            color: "transparent"

            Rectangle {
                anchors.fill: parent
                radius: 8
                color: Theme.popupBg
                border.width: 1
                border.color: Theme.border

                TextInput {
                    id: input
                    x: 20
                    y: 18
                    width: parent.width - 40
                    color: Theme.fg
                    font.pixelSize: 20
                    clip: true

                    Component.onCompleted: forceActiveFocus()
                    onTextChanged: list.currentIndex = 0

                    Keys.onEscapePressed: root.open = false
                    Keys.onDownPressed: list.incrementCurrentIndex()
                    Keys.onUpPressed: list.decrementCurrentIndex()
                    Keys.onReturnPressed: root.launch(list.model[list.currentIndex])
                    Keys.onEnterPressed: root.launch(list.model[list.currentIndex])

                    BarText {
                        visible: input.text === ""
                        color: Theme.fgMuted
                        text: "Search apps"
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
                    y: 65
                    width: parent.width - 16
                    height: parent.height - y - 8
                    clip: true
                    model: root.search(input.text)

                    delegate: Rectangle {
                        id: row
                        required property var modelData
                        required property int index

                        width: ListView.view.width
                        height: 40
                        radius: 8
                        color: ListView.isCurrentItem ? Theme.hoverBg : "transparent"

                        IconImage {
                            x: 10
                            anchors.verticalCenter: parent.verticalCenter
                            implicitSize: 24
                            source: Quickshell.iconPath(row.modelData.icon, "application-x-executable")
                        }

                        BarText {
                            x: 46
                            anchors.verticalCenter: parent.verticalCenter
                            text: row.modelData.name
                        }

                        MouseArea {
                            anchors.fill: parent
                            onClicked: root.launch(row.modelData)
                        }
                    }
                }
            }
        }
    }
}
