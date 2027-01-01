pragma Singleton
import Quickshell

Singleton {
    readonly property var leftModules: ["logo", "appName", "workspaces"]
    readonly property var centerModules: ["media"]
    readonly property var rightModules: ["tray", "battery",  "volume", "clock"]

    readonly property string clockFormat: "ddd d MMM  h:mm AP"

    readonly property real volumeStep: 0.05
    readonly property int batteryLow: 30
    readonly property int batteryCritical: 20
    readonly property int mediaMaxWidth: 360

	readonly property string osdPosition: "topRight"
	readonly property int osdTimeout: 1500          
	readonly property int brightnessStep: 5  
	readonly property var terminal: ["kitty", "-e"]
	readonly property string lockWallpaper: "/home/nv/Downloads/into-the-spider-verse.jpg" 

    // separator: true draws a line above that entry
    readonly property var powerMenu: [
        { label: "Lock Screen", command: ["qs", "ipc", "call", "lock", "lock"] },
        { label: "Sleep", command: ["systemctl", "suspend"] },
        { label: "Restart", command: ["systemctl", "reboot"], separator: true },
        { label: "Shut Down", command: ["systemctl", "poweroff"] },
        { label: "Log Out", command: ["niri", "msg", "action", "quit"], separator: true }
    ]
}
