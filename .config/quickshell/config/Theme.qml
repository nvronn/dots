pragma Singleton
import QtQuick
import Quickshell

// Colors with 8 digits are #AARRGGBB.
Singleton {
    // colors
    readonly property color barBg: "#cc1e1e20"
    readonly property color popupBg: "#f22a2a2c"
    readonly property color hoverBg: "#26ffffff"
    readonly property color activeBg: "#40ffffff"
    readonly property color border: "#33ffffff"
    readonly property color outline: "#80ffffff"
    readonly property color fg: "#f5f5f7"
    readonly property color fgMuted: "#8e8e93"
    readonly property color accent: "#0a84ff"
    readonly property color success: "#30d158"
    readonly property color critical: "#ff453a"

    // text
    readonly property string fontFamily: "Inter"
    readonly property int fontSize: 13
    readonly property int fontSizeSmall: 12
    readonly property int fontWeight: Font.Medium

    // sizes
    readonly property int barHeight: 28
    readonly property int barPadding: 10
    readonly property int iconSize: 16
    readonly property int iconSizeSmall: 12
    readonly property int itemHeight: 22
    readonly property int itemPadding: 14
    readonly property int spacing: 2
    readonly property int traySpacing: 14
    readonly property int radius: 5
    readonly property int popupRadius: 10
    readonly property int popupPadding: 5
    readonly property int menuWidth: 200
    readonly property int menuItemHeight: 24
}
