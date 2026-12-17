// SPDX-License-Identifier: GPL-3.0-or-later
import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

Item {
    id: root

    property string query: ""

    readonly property var shortcuts: [
        { category: "The basics", keys: ["Meta", "Space"], title: "Radial launcher", detail: "Type to filter applications. Arrows select. Enter launches." },
        { category: "The basics", keys: ["Meta", "Shift", "Space"], title: "Polar Hub", detail: "Clock, health, updates and quick actions in one radial view." },
        { category: "The basics", keys: ["Meta", "/"], title: "Keyboard shortcuts", detail: "This window. Search it by typing." },
        { category: "The basics", keys: ["Meta", "Shift", "W"], title: "Welcome window", detail: "The four starting points: keyboard, health, handbook and settings." },
        { category: "The basics", keys: ["Esc"], title: "Close a Polar Bear window", detail: "Closes the launcher, hub, welcome or this cheatsheet." },

        { category: "Applications", keys: ["Meta", "Return"], title: "Terminal", detail: "Konsole with the Polar Night profile." },
        { category: "Applications", keys: ["Meta", "E"], title: "Files", detail: "Dolphin." },
        { category: "Applications", keys: ["Meta", "Shift", "F"], title: "Browser", detail: "Firefox with the Polar Bear start page." },
        { category: "Applications", keys: ["Meta", "V"], title: "Clipboard history", detail: "Klipper." },
        { category: "Applications", keys: ["Meta", "."], title: "Emoji picker", detail: "Plasma emoji selector." },

        { category: "Windows", keys: ["Alt", "Tab"], title: "Switch windows", detail: "Hold Alt and tap Tab. Shift reverses." },
        { category: "Windows", keys: ["Meta", "←"], title: "Snap left", detail: "Meta + any arrow snaps and tiles a window." },
        { category: "Windows", keys: ["Meta", "→"], title: "Snap right", detail: "Meta + any arrow snaps and tiles a window." },
        { category: "Windows", keys: ["Alt", "F4"], title: "Close window", detail: "Closes the focused window." },
        { category: "Windows", keys: ["Meta", "D"], title: "Show desktop", detail: "Reveals the desktop and wallpaper." },
        { category: "Windows", keys: ["Meta", "1"], title: "Desktop 1", detail: "Meta + 1 through 4 switch virtual desktops." },
        { category: "Windows", keys: ["Meta", "2"], title: "Desktop 2", detail: "Meta + 1 through 4 switch virtual desktops." },
        { category: "Windows", keys: ["Meta", "3"], title: "Desktop 3", detail: "Meta + 1 through 4 switch virtual desktops." },
        { category: "Windows", keys: ["Meta", "4"], title: "Desktop 4", detail: "Meta + 1 through 4 switch virtual desktops." },

        { category: "System", keys: ["Meta", "L"], title: "Lock screen", detail: "Locks immediately. Your session stays running." },
        { category: "System", keys: ["Print"], title: "Screenshot", detail: "Spectacle. Choose region, window or full screen." },
        { category: "System", keys: ["Ctrl", "Alt", "T"], title: "Terminal (fallback)", detail: "Works in most applications and sessions." },
        { category: "System", keys: ["Meta", "Shift", "I"], title: "Install Polar Bear OS", detail: "Opens the guided installer in a terminal. The live image only." },
        { category: "System", keys: ["Super"], title: "Open the application menu", detail: "The top panel launcher is fully keyboard navigable." }
    ]

    function matches(item) {
        const q = query.trim().toLowerCase()
        if (q.length === 0)
            return true
        const haystack = (item.category + " " + item.title + " " + item.detail + " " + item.keys.join(" ")).toLowerCase()
        return haystack.indexOf(q) !== -1
    }

    Rectangle {
        anchors.fill: parent
        gradient: Gradient {
            GradientStop { position: 0.0; color: "#071426" }
            GradientStop { position: 1.0; color: "#0B2140" }
        }
    }

    Repeater {
        model: 3
        Rectangle {
            anchors.centerIn: parent
            width: parent.height * (0.45 + index * 0.18)
            height: width
            radius: width / 2
            color: "transparent"
            border.width: 1
            border.color: polarbear.colorGlacier
            opacity: 0.06
        }
    }

    ColumnLayout {
        anchors.fill: parent
        anchors.margins: 52
        spacing: 22

        Row {
            Layout.fillWidth: true
            spacing: 20
            Image {
                source: "file:///usr/share/polarbear/branding/logo.svg"
                width: 62
                height: 62
                smooth: true
            }
            Column {
                anchors.verticalCenter: parent.verticalCenter
                spacing: 2
                Text {
                    text: "Keyboard shortcuts"
                    color: polarbear.colorIce
                    font.family: "Noto Sans"
                    font.pixelSize: 30
                    font.weight: Font.DemiBold
                }
                Text {
                    text: "Polar Bear OS is designed to be driven from the keyboard."
                    color: polarbear.colorMuted
                    font.family: "Noto Sans"
                    font.pixelSize: 13
                }
            }
        }

        Rectangle {
            Layout.fillWidth: true
            height: 48
            radius: 14
            color: "#0A1C34"
            border.width: 1
            border.color: search.activeFocus ? polarbear.colorAccent : "#23446D"

            TextInput {
                id: search
                anchors.fill: parent
                anchors.leftMargin: 18
                anchors.rightMargin: 18
                verticalAlignment: TextInput.AlignVCenter
                color: polarbear.colorIce
                selectionColor: polarbear.colorPolar
                font.family: "Noto Sans"
                font.pixelSize: 16
                focus: true
                clip: true
                onTextChanged: root.query = text
                Keys.onPressed: (event) => {
                    if (event.key === Qt.Key_Escape) {
                        polarbear.quitApp()
                        event.accepted = true
                    } else if (event.key === Qt.Key_Down) {
                        list.contentY = Math.min(list.contentHeight - list.height, list.contentY + 56)
                        event.accepted = true
                    } else if (event.key === Qt.Key_Up) {
                        list.contentY = Math.max(0, list.contentY - 56)
                        event.accepted = true
                    }
                }
            }

            Text {
                anchors.fill: parent
                anchors.leftMargin: 18
                verticalAlignment: Text.AlignVCenter
                text: "Search shortcuts…"
                color: polarbear.colorMuted
                opacity: 0.7
                font.family: "Noto Sans"
                font.pixelSize: 16
                visible: search.text.length === 0
            }
        }

        Flickable {
            id: list
            Layout.fillWidth: true
            Layout.fillHeight: true
            contentHeight: shortcutColumn.height
            clip: true
            boundsBehavior: Flickable.StopAtBounds
            ScrollBar.vertical: ScrollBar { policy: ScrollBar.AsNeeded }

            Column {
                id: shortcutColumn
                width: list.width
                spacing: 6

                Repeater {
                    model: root.shortcuts.length

                    Item {
                        readonly property var entry: root.shortcuts[index]
                        width: shortcutColumn.width
                        height: root.matches(entry) ? 66 : 0
                        visible: root.matches(entry)

                        Rectangle {
                            anchors.fill: parent
                            anchors.bottomMargin: 5
                            radius: 12
                            color: "#0B1E36"
                            border.width: 1
                            border.color: "#1C3A5E"
                        }

                        Row {
                            anchors.left: parent.left
                            anchors.leftMargin: 18
                            anchors.verticalCenter: parent.verticalCenter
                            spacing: 7

                            Repeater {
                                model: entry.keys.length
                                Rectangle {
                                    height: 28
                                    width: Math.max(34, keyText.implicitWidth + 20)
                                    radius: 7
                                    color: "#153659"
                                    border.width: 1
                                    border.color: "#2A5588"
                                    Text {
                                        id: keyText
                                        anchors.centerIn: parent
                                        text: entry.keys[index]
                                        color: polarbear.colorFrost
                                        font.family: "Noto Sans Mono"
                                        font.pixelSize: 11
                                        font.weight: Font.DemiBold
                                    }
                                }
                            }
                        }

                        Column {
                            anchors.left: parent.left
                            anchors.leftMargin: 360
                            anchors.right: parent.right
                            anchors.rightMargin: 20
                            anchors.verticalCenter: parent.verticalCenter
                            spacing: 2
                            Text {
                                text: entry.title
                                color: polarbear.colorIce
                                font.family: "Noto Sans"
                                font.pixelSize: 14
                                font.weight: Font.DemiBold
                            }
                            Text {
                                width: parent.width
                                text: entry.detail
                                color: polarbear.colorMuted
                                font.family: "Noto Sans"
                                font.pixelSize: 11
                                elide: Text.ElideRight
                            }
                        }
                    }
                }
            }
        }

        Text {
            Layout.fillWidth: true
            horizontalAlignment: Text.AlignHCenter
            text: "Tip: the radial launcher is the fastest path to any application. Meta+Space, type a few letters, Enter."
            color: polarbear.colorMuted
            font.family: "Noto Sans"
            font.pixelSize: 12
            opacity: 0.8
        }
    }

    Shortcut {
        sequence: "Escape"
        onActivated: polarbear.quitApp()
    }

    Component.onCompleted: search.forceActiveFocus()
}
