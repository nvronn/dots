pragma Singleton
import QtQuick
import Quickshell
import Quickshell.Io
import qs.config

Singleton {
    id: root

    property real value: 0 // 0 to 1
    property int pending: 0

    signal osdRequested

    function step(direction) {
        pending += direction;
        run();
    }

    // key presses that arrive while busy are added up and applied next
    function run() {
        if (proc.running || pending === 0)
            return;
        const amount = Math.abs(pending) * Config.brightnessStep + "%" + (pending > 0 ? "+" : "-");
        pending = 0;
        proc.command = ["brightnessctl", "-c", "backlight", "--min-value=1", "-m", "set", amount];
        proc.running = true;
    }

    Process {
        id: proc
        onRunningChanged: if (!running)
            root.run()

        stdout: StdioCollector {
            onStreamFinished: {
                // device,class,current,percent%,max
                const fields = this.text.trim().split(",");
                if (fields.length < 5)
                    return;
                root.value = parseInt(fields[3]) / 100;
                root.osdRequested();
            }
        }
    }
}
