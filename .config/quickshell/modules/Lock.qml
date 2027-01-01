import QtQuick
import Quickshell
import Quickshell.Io
import Quickshell.Wayland
import Quickshell.Services.Pam
import qs.config
import qs.components

Scope {
    id: root

    property string password: ""
    property string error: ""

    function submit() {
        if (password === "" || pam.active)
            return;
        error = "";
        pam.start();
    }

    IpcHandler {
        target: "lock"
        function lock(): void {
            session.locked = true;
        }
    }

    PamContext {
        id: pam
        onPamMessage: if (responseRequired)
            respond(root.password)
        onCompleted: result => {
            root.password = "";
            if (result === PamResult.Success)
                session.locked = false;
            else
                root.error = "Wrong password";
        }
    }

    SystemClock {
        id: clock
        precision: SystemClock.Minutes
    }

    WlSessionLock {
        id: session

        WlSessionLockSurface {
            color: "#101014"

            Image {
                anchors.fill: parent
                source: Config.lockWallpaper ? "file://" + Config.lockWallpaper : ""
                fillMode: Image.PreserveAspectCrop
            }

            Rectangle {
                anchors.fill: parent
                color: "#66000000"
            }

            Column {
                anchors.horizontalCenter: parent.horizontalCenter
                y: parent.height * 0.12

                BarText {
                    anchors.horizontalCenter: parent.horizontalCenter
                    text: Qt.formatDateTime(clock.date, "dddd, d MMMM")
                    font.pixelSize: 22
                }

                BarText {
                    anchors.horizontalCenter: parent.horizontalCenter
                    text: Qt.formatDateTime(clock.date, "h:mm")
                    font.pixelSize: 96
                    font.weight: Font.Bold
                }
            }

            Column {
                anchors.horizontalCenter: parent.horizontalCenter
                y: parent.height * 0.75
                spacing: 10

                Rectangle {
                    width: 240
                    height: 34
                    radius: 17
                    color: Theme.activeBg

                    TextInput {
                        id: input
                        anchors.fill: parent
                        anchors.leftMargin: 16
                        anchors.rightMargin: 16
                        verticalAlignment: TextInput.AlignVCenter
                        echoMode: TextInput.Password
                        color: Theme.fg
                        clip: true
                        focus: true
                        readOnly: pam.active

                        Component.onCompleted: forceActiveFocus()
                        onTextEdited: root.password = text
                        onAccepted: root.submit()
                        Keys.onEscapePressed: root.password = ""

                        Connections {
                            target: root
                            function onPasswordChanged() {
                                if (input.text !== root.password)
                                    input.text = root.password;
                            }
                        }
                    }
                }

                BarText {
                    anchors.horizontalCenter: parent.horizontalCenter
                    text: pam.active ? "Checking…" : root.error || "Enter password"
                    color: root.error ? Theme.critical : Theme.fgMuted
                }
            }
        }
    }
}
