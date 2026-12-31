import QtQuick
import Quickshell
import qs.config

Image {
    required property string name
    property int size: Theme.iconSize

    width: size
    height: size
    source: "file://" + Quickshell.shellPath("icons/" + name + ".svg")
    sourceSize: Qt.size(size * 2, size * 2)
    fillMode: Image.PreserveAspectFit
    mipmap: true
}
