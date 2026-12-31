import QtQuick
import qs.config
import qs.components
import qs.services

BarText {
    property bool shown: true

    leftPadding: 8
    rightPadding: 14
    text: Niri.appName
    font.weight: Font.Bold
}
