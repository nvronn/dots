import QtQuick
import Quickshell
import Quickshell.Io
import Quickshell.Wayland
import Quickshell.Services.Pam
import qs.config

Scope {
    id: root

    property string password: ""
    property string status: ""
    property bool testing: false // auto-unlocks after 30s; set false once verified

    function submit() {
        if (pam.active || password === "")
            return;
        status = "Checking...";
        if (!pam.start()) {
            password = "";
            status = "Could not start PAM";
        }
    }

    function unlock() {
        if (pam.active)
            pam.abort();
        password = "";
        status = "";
        sessionLock.locked = false;
    }

    IpcHandler {
        target: "lock"
        function activate(): void {
            root.password = "";
            root.status = "";
            sessionLock.locked = true;
        }
    }

    PamContext {
        id: pam
        // Use a dedicated /etc/pam.d/quickshell config (or "passwd" / "login" depending on your distro)
        config: "passwd"

        onPamMessage: {
            if (responseRequired) {
                respond(root.password);
                root.password = "";
            } else if (message !== "") {
                root.status = message;
            }
        }

        onCompleted: result => {
            root.password = "";
            if (result === PamResult.Success) {
                root.unlock();
            } else {
                root.status = "Wrong password";
            }
        }

        onError: error => {
            root.password = "";
            root.status = "PAM error: " + error;
        }
    }

    Timer {
        interval: 30000
        running: root.testing && sessionLock.locked
        onTriggered: root.unlock()
    }

    SystemClock {
        id: clock
        precision: SystemClock.Minutes
    }

    WlSessionLock {
        id: sessionLock

        WlSessionLockSurface {
            id: surface
            color: "#1e1e1e"

            // Only show the password prompt on the primary screen (or the focused surface)
            readonly property bool isPrimary: surface.screen === Quickshell.screens[0]

            Column {
                anchors.centerIn: parent
                spacing: 16

                Text {
                    anchors.horizontalCenter: parent.horizontalCenter
                    color: Theme.fg
                    font.pixelSize: 72
                    text: Qt.formatDateTime(clock.date, "hh:mm")
                }

                Rectangle {
                    visible: surface.isPrimary
                    anchors.horizontalCenter: parent.horizontalCenter
                    width: 280
                    height: 40
                    radius: 12
                    color: "#2c2c2e"
                    opacity: pam.active ? 0.6 : 1.0

                    TextInput {
                        id: input
                        anchors.fill: parent
                        anchors.margins: 10
                        color: Theme.fg
                        echoMode: TextInput.Password
                        clip: true
                        enabled: !pam.active
                        focus: surface.isPrimary

                        Component.onCompleted: {
                            if (surface.isPrimary)
                                forceActiveFocus();
                        }

                        onEnabledChanged: {
                            if (enabled && surface.isPrimary)
                                forceActiveFocus();
                        }

                        onTextEdited: root.password = text
                        onAccepted: root.submit()

                        Connections {
                            target: root
                            function onPasswordChanged() {
                                if (input.text !== root.password)
                                    input.text = root.password;
                            }
                        }
                    }
                }

                Text {
                    visible: surface.isPrimary && root.status !== ""
                    anchors.horizontalCenter: parent.horizontalCenter
                    color: Theme.fgMuted
                    text: root.status
                }
            }
        }
    }
}
