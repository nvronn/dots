import QtQuick
import Quickshell
import Quickshell.Io
import Quickshell.Wayland
import qs.config
import qs.components
import qs.services

Scope {
    id: root

    property bool showing: false
    property string kind: "volume"

    readonly property bool topRight: Config.osdPosition === "topRight"
    readonly property bool dimmed: (kind === "volume" && Audio.muted) || (kind === "mic" && Audio.micMuted)
    readonly property real value: kind === "volume" ? Audio.volume : kind === "mic" ? Audio.micVolume : Brightness.value
    readonly property string title: kind === "volume" ? "Sound" : kind === "mic" ? "Microphone" : "Display"
    readonly property string iconName: kind === "volume" ? Audio.icon : kind === "mic" ? (Audio.micMuted ? "mic-mute" : "mic") : "brightness"

    function show(newKind) {
        kind = newKind;
        showing = true;
        hideTimer.restart();
    }

    Connections {
        target: Audio
        function onOsdRequested() {
            root.show("volume");
        }
        function onMicOsdRequested() {
            root.show("mic");
        }
    }

    Connections {
        target: Brightness
        function onOsdRequested() {
            root.show("brightness");
        }
    }

    IpcHandler {
        target: "brightness"

        function up(): void {
            Brightness.step(1);
        }
        function down(): void {
            Brightness.step(-1);
        }
    }

    Timer {
        id: hideTimer
        interval: Config.osdTimeout
        onTriggered: root.showing = false
    }

    LazyLoader {
        active: root.showing

        PanelWindow {
            WlrLayershell.layer: WlrLayer.Overlay
            exclusiveZone: 0
            mask: Region {} // clicks pass through

            anchors {
                top: root.topRight
                right: root.topRight
                bottom: !root.topRight
            }
            margins {
                top: 8
                right: 10
                bottom: 80
            }

            implicitWidth: 260
            implicitHeight: 58
            color: "transparent"

            Rectangle {
                anchors.fill: parent
                radius: 14
                color: Theme.popupBg
                border.width: 1
                border.color: Theme.border

                BarText {
                    x: 14
                    y: 9
					text: root.title
                }

                BarText {
                    anchors.right: parent.right
                    anchors.rightMargin: 14
                    y: 9
                    color: Theme.fgMuted
                    text: root.dimmed ? "Muted" : Math.round(root.value * 100) + "%"
                }

                SvgIcon {
                    x: 14
                    y: 32
					name: root.iconName
                }

                Rectangle {
                    x: 38
                    y: 37
                    width: parent.width - x - 14
                    height: 6
                    radius: 3
                    color: Theme.hoverBg

                    Rectangle {
                        width: parent.width * Math.min(1, root.value)
                        height: parent.height
                        radius: parent.radius
                        color: root.dimmed ? Theme.fgMuted : Theme.fg

                        Behavior on width {
                            NumberAnimation {
                                duration: 100
                            }
                        }
                    }
                }
            }
        }
    }
}
