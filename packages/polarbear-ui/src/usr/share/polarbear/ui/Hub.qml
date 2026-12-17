// SPDX-License-Identifier: GPL-3.0-or-later
import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

Item {
    id: root

    property var stats: ({})
    property int actionIndex: 0

    readonly property var actions: [
        { label: "Terminal",  hint: "Meta+Return", icon: "utilities-terminal",         command: "terminal" },
        { label: "Files",     hint: "Meta+E",      icon: "system-file-manager",        command: "files" },
        { label: "Browser",   hint: "Meta+Shift+F", icon: "firefox",                    command: "browser" },
        { label: "Settings",  hint: "Meta+,",      icon: "preferences-system",      command: "settings" },
        { label: "Lock",      hint: "Meta+L",      icon: "system-lock-screen",         command: "lock" },
        { label: "Install",   hint: "Meta+Shift+I",      icon: "system-software-install", command: "install" },
        { label: "Close",     hint: "Esc",         icon: "window-close",               command: "close" }
    ]

    readonly property var nodes: [
        {
            label: "Memory",
            value: (stats.memUsedPct !== undefined ? stats.memUsedPct : 0) + "%",
            detail: (stats.memUsedGiB !== undefined ? stats.memUsedGiB : "0") + " / " + (stats.memTotalGiB !== undefined ? stats.memTotalGiB : "0") + " GB",
            progress: (stats.memUsedPct !== undefined ? stats.memUsedPct : 0) / 100
        },
        {
            label: "Disk",
            value: (stats.diskUsedPct !== undefined ? stats.diskUsedPct : 0) + "%",
            detail: (stats.diskFreeGiB !== undefined ? stats.diskFreeGiB : "0") + " GB free",
            progress: (stats.diskUsedPct !== undefined ? stats.diskUsedPct : 0) / 100
        },
        {
            label: "Load",
            value: stats.load1 !== undefined ? stats.load1 : "0.00",
            detail: "1 minute average",
            progress: Math.min(1, (parseFloat(stats.load1) || 0) / 8)
        },
        {
            label: "Updates",
            value: stats.updates !== undefined ? stats.updates : "0",
            detail: (stats.updates === "0" || stats.updates === undefined) ? "system is current" : "ready to install",
            progress: 0
        },
        {
            label: "Uptime",
            value: stats.uptime !== undefined ? stats.uptime : "—",
            detail: stats.host !== undefined ? stats.host : "",
            progress: 0
        }
    ]

    function refresh() {
        stats = polarbear.stats()
    }

    function runAction(index) {
        const command = actions[index].command
        if (command === "terminal")
            polarbear.run("konsole", [])
        else if (command === "files")
            polarbear.run("dolphin", [])
        else if (command === "browser")
            polarbear.run("firefox", [])
        else if (command === "settings")
            polarbear.run("systemsettings", [])
        else if (command === "lock")
            polarbear.runShell("loginctl lock-session")
        else if (command === "install")
            polarbear.run("konsole", ["-e", "polarbear-install"])
        else if (command === "close")
            polarbear.quitApp()

        if (command !== "lock" && command !== "install")
            polarbear.quitApp()
    }

    Component.onCompleted: refresh()
    onActionIndexChanged: actionIndex = Math.max(0, Math.min(actions.length - 1, actionIndex))

    Timer {
        interval: 2000
        running: true
        repeat: true
        onTriggered: root.refresh()
    }

    Rectangle {
        anchors.fill: parent
        gradient: Gradient {
            GradientStop { position: 0.0; color: "#08172C" }
            GradientStop { position: 0.55; color: "#0A1F3B" }
            GradientStop { position: 1.0; color: "#040C18" }
        }
    }

    Rectangle {
        anchors.centerIn: parent
        width: parent.height * 1.18
        height: width
        radius: width / 2
        color: "#123B7A"
        opacity: 0.22
    }

    Repeater {
        model: 5
        Rectangle {
            anchors.centerIn: parent
            width: parent.height * (0.38 + index * 0.14)
            height: width
            radius: width / 2
            color: "transparent"
            border.width: 1
            border.color: polarbear.colorGlacier
            opacity: 0.10 - index * 0.012
        }
    }

    Repeater {
        model: 28
        Rectangle {
            width: index % 4 === 0 ? 3 : 2
            height: width
            radius: width / 2
            color: polarbear.colorFrost
            opacity: 0.08 + ((index * 29) % 40) / 100
            x: ((index * 151) % 100) / 100 * root.width
            y: ((index * 71) % 100) / 100 * root.height
        }
    }

    Image {
        source: "file:///usr/share/polarbear/branding/wordmark.svg"
        width: 260
        height: 56
        fillMode: Image.PreserveAspectFit
        smooth: true
        x: 48
        y: 38
    }

    Text {
        anchors.right: parent.right
        anchors.rightMargin: 48
        anchors.top: parent.top
        anchors.topMargin: 44
        text: "POLAR HUB   ·   META+SHIFT+SPACE"
        color: polarbear.colorMuted
        font.family: "Noto Sans Mono"
        font.pixelSize: 12
        font.letterSpacing: 1.2
    }

    Column {
        anchors.centerIn: parent
        spacing: 4
        Text {
            anchors.horizontalCenter: parent.horizontalCenter
            text: Qt.formatTime(new Date(), "HH:mm")
            color: polarbear.colorIce
            font.family: "Noto Sans"
            font.pixelSize: 60
            font.weight: Font.Light
        }
        Text {
            anchors.horizontalCenter: parent.horizontalCenter
            text: Qt.formatDate(new Date(), "dddd, d MMMM yyyy")
            color: polarbear.colorFrost
            font.family: "Noto Sans"
            font.pixelSize: 15
            opacity: 0.8
        }
        Text {
            anchors.horizontalCenter: parent.horizontalCenter
            text: {
                const hour = new Date().getHours()
                const greeting = hour < 5 ? "Still awake" : hour < 12 ? "Good morning" : hour < 18 ? "Good afternoon" : "Good evening"
                return greeting + ", " + (stats.user !== undefined ? stats.user : polarbear.user)
            }
            color: polarbear.colorMuted
            font.family: "Noto Sans"
            font.pixelSize: 13
            topPadding: 10
        }
    }

    Repeater {
        model: 5

        Item {
            id: node
            readonly property var data: root.nodes[index]
            readonly property real angle: -Math.PI / 2 + index * 2 * Math.PI / 5
            readonly property real orbitRadius: Math.min(root.width, root.height) * 0.335
            width: 176
            height: 132
            x: root.width / 2 + Math.cos(angle) * orbitRadius - width / 2
            y: root.height / 2 + Math.sin(angle) * orbitRadius - height / 2

            Rectangle {
                anchors.fill: parent
                radius: 24
                color: "#0C2039"
                border.width: 1
                border.color: "#23446D"
                opacity: 0.92
            }

            Column {
                anchors.centerIn: parent
                width: parent.width - 30
                spacing: 5
                Text {
                    anchors.horizontalCenter: parent.horizontalCenter
                    text: node.data.label.toUpperCase()
                    color: polarbear.colorMuted
                    font.family: "Noto Sans Mono"
                    font.pixelSize: 10
                    font.letterSpacing: 1.6
                }
                Text {
                    anchors.horizontalCenter: parent.horizontalCenter
                    text: node.data.value
                    color: polarbear.colorIce
                    font.family: "Noto Sans"
                    font.pixelSize: 27
                    font.weight: Font.DemiBold
                }
                Text {
                    anchors.horizontalCenter: parent.horizontalCenter
                    width: parent.width
                    horizontalAlignment: Text.AlignHCenter
                    text: node.data.detail
                    color: polarbear.colorMuted
                    font.family: "Noto Sans"
                    font.pixelSize: 10
                    elide: Text.ElideRight
                    opacity: 0.8
                }
                Rectangle {
                    anchors.horizontalCenter: parent.horizontalCenter
                    width: parent.width
                    height: 4
                    radius: 2
                    color: "#132F52"
                    visible: node.data.progress > 0
                    Rectangle {
                        width: parent.width * Math.max(0, Math.min(1, node.data.progress))
                        height: parent.height
                        radius: 2
                        color: polarbear.colorAccent
                    }
                }
            }
        }
    }

    Rectangle {
        anchors.horizontalCenter: parent.horizontalCenter
        anchors.bottom: parent.bottom
        anchors.bottomMargin: 90
        width: actionRow.implicitWidth + 28
        height: 58
        radius: 18
        color: "#09182C"
        border.width: 1
        border.color: "#1D3A5E"

        Row {
            id: actionRow
            anchors.centerIn: parent
            spacing: 5

            Repeater {
                model: root.actions.length

                Rectangle {
                    readonly property bool isSelected: root.actionIndex === index
                    width: Math.max(92, label.implicitWidth + 34)
                    height: 44
                    radius: 12
                    color: isSelected ? polarbear.colorPolar : "transparent"
                    border.width: isSelected ? 0 : 1
                    border.color: "#1E3C60"

                    Row {
                        anchors.centerIn: parent
                        spacing: 7
                        Image {
                            anchors.verticalCenter: parent.verticalCenter
                            width: 18
                            height: 18
                            source: "image://theme/" + root.actions[index].icon
                            sourceSize.width: 32
                            sourceSize.height: 32
                            fillMode: Image.PreserveAspectFit
                            opacity: isSelected ? 1.0 : 0.8
                        }
                        Text {
                            id: label
                            anchors.verticalCenter: parent.verticalCenter
                            text: root.actions[index].label
                            color: polarbear.colorIce
                            font.family: "Noto Sans"
                            font.pixelSize: 12
                            font.weight: isSelected ? Font.DemiBold : Font.Normal
                        }
                    }

                    MouseArea {
                        anchors.fill: parent
                        hoverEnabled: true
                        onEntered: root.actionIndex = index
                        onClicked: {
                            root.actionIndex = index
                            root.runAction(index)
                        }
                    }
                }
            }
        }
    }

    Text {
        anchors.horizontalCenter: parent.horizontalCenter
        anchors.bottom: parent.bottom
        anchors.bottomMargin: 44
        text: "← → select action   ·   ↵ run   ·   esc close"
        color: polarbear.colorMuted
        font.family: "Noto Sans Mono"
        font.pixelSize: 11
        opacity: 0.75
    }

    Keys.onPressed: (event) => {
        if (event.key === Qt.Key_Escape) {
            polarbear.quitApp()
            event.accepted = true
        } else if (event.key === Qt.Key_Left || event.key === Qt.Key_Up || event.key === Qt.Key_Backtab) {
            root.actionIndex = (root.actionIndex - 1 + root.actions.length) % root.actions.length
            event.accepted = true
        } else if (event.key === Qt.Key_Right || event.key === Qt.Key_Down || event.key === Qt.Key_Tab) {
            root.actionIndex = (root.actionIndex + 1) % root.actions.length
            event.accepted = true
        } else if (event.key === Qt.Key_Return || event.key === Qt.Key_Enter) {
            root.runAction(root.actionIndex)
            event.accepted = true
        }
    }

    focus: true
    Component.onCompleted: forceActiveFocus()
}
