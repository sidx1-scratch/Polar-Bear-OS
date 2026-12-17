// SPDX-License-Identifier: GPL-3.0-or-later
import QtQuick
import QtQuick.Window
import QtQuick.Controls

Window {
    id: root
    visible: true
    color: polarbear.colorNavy
    title: "Polar Bear OS"

    readonly property bool overlay: polarbear.mode === "radial" || polarbear.mode === "hub"
    flags: overlay ? (Qt.FramelessWindowHint | Qt.WindowStaysOnTopHint) : Qt.Window
    visibility: overlay ? Window.FullScreen : Window.Windowed
    width: 1180
    height: 780
    minimumWidth: 900
    minimumHeight: 620

    Loader {
        anchors.fill: parent
        source: {
            switch (polarbear.mode) {
            case "radial": return "Radial.qml"
            case "hub": return "Hub.qml"
            case "keys": return "Keys.qml"
            default: return "Welcome.qml"
            }
        }
    }

    Shortcut {
        sequence: "Escape"
        enabled: !root.overlay
        onActivated: polarbear.quitApp()
    }

    Component.onCompleted: {
        if (overlay) {
            raise()
            requestActivate()
        }
    }
}
