import QtQuick
import qs.config

Row {
    id: root

    required property var names
    required property string outputName

    spacing: Theme.spacing

    Component { id: logo; LogoMenu {} }
    Component { id: appName; AppName {} }
    Component { id: workspaces; Workspaces { outputName: root.outputName } }
    Component { id: media; Media {} }
    Component { id: tray; SysTray {} }
    Component { id: battery; Battery {} }
    Component { id: wifi; Wifi {} }
    Component { id: volume; Volume {} }
    Component { id: clock; Clock {} }

    readonly property var registry: ({
        logo: logo,
        appName: appName,
        workspaces: workspaces,
        media: media,
        tray: tray,
        battery: battery,
        wifi: wifi,
        volume: volume,
        clock: clock
    })

    Repeater {
        model: root.names

        Loader {
            required property string modelData
            anchors.verticalCenter: parent.verticalCenter
            sourceComponent: root.registry[modelData] ?? null
            visible: item ? item.shown : false
        }
    }
}
