// SPDX-License-Identifier: GPL-3.0-or-later
import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

Item {
    id: root

    readonly property var cards: [
        {
            title: "Learn the keyboard",
            detail: "Every important action has a global shortcut. Meta + Space opens the radial launcher; Meta + / shows the full map.",
            action: "keys",
            command: "polarbear-ui -m keys"
        },
        {
            title: "Check the system",
            detail: "Run the doctor to look at services, storage, network, updates and boot in one calm report.",
            action: "doctor",
            command: "polarbear-doctor"
        },
        {
            title: "Read the handbook",
            detail: "Installation, recovery, snapshots and the reasoning behind Polar Bear OS live in the local documentation.",
            action: "docs",
            command: ""
        },
        {
            title: "Make it yours",
            detail: "Change the wallpaper, panel and colours in System Settings. The Polar Bear identity is a starting point, not a cage.",
            action: "settings",
            command: "systemsettings"
        }
    ]

    property int focusedCard: 0

    function runCard(index) {
        const card = cards[index]
        if (card.action === "docs") {
            polarbear.openPath("/usr/share/doc/polarbear")
        } else if (card.action === "keys") {
            polarbear.run("polarbear-ui", ["-m", "keys"])
            polarbear.quitApp()
        } else if (card.action === "doctor") {
            polarbear.run("konsole", ["-e", "polarbear-doctor"])
        } else {
            polarbear.run(card.command, [])
        }
    }

    Rectangle {
        anchors.fill: parent
        gradient: Gradient {
            GradientStop { position: 0.0; color: "#F4F8FF" }
            GradientStop { position: 0.55; color: "#E6F0FF" }
            GradientStop { position: 1.0; color: "#D3E4FF" }
        }
    }

    // A quiet polar arc behind the content.
    Rectangle {
        anchors.right: parent.right
        anchors.verticalCenter: parent.verticalCenter
        width: parent.height * 1.4
        height: width
        radius: width / 2
        x: parent.width - width * 0.55
        color: "#C9DEFF"
        opacity: 0.45
    }
    Rectangle {
        anchors.right: parent.right
        anchors.verticalCenter: parent.verticalCenter
        width: parent.height * 1.05
        height: width
        radius: width / 2
        x: parent.width - width * 0.42
        color: "#B7D2FF"
        opacity: 0.35
    }

    ColumnLayout {
        anchors.fill: parent
        anchors.margins: 56
        spacing: 26

        RowLayout {
            Layout.fillWidth: true
            spacing: 22

            Image {
                source: "file:///usr/share/polarbear/branding/logo.svg"
                Layout.preferredWidth: 78
                Layout.preferredHeight: 78
                fillMode: Image.PreserveAspectFit
                smooth: true
            }

            ColumnLayout {
                spacing: 2
                Text {
                    text: "Welcome to Polar Bear OS"
                    color: "#071426"
                    font.family: "Noto Sans"
                    font.pixelSize: 30
                    font.weight: Font.DemiBold
                }
                Text {
                    text: "A calmer way to compute. Built on Arch, shaped around the keyboard."
                    color: "#2F5A8A"
                    font.family: "Noto Sans"
                    font.pixelSize: 14
                }
            }

            Item { Layout.fillWidth: true }

            Rectangle {
                visible: polarbear.live
                Layout.preferredWidth: liveRow.implicitWidth + 28
                Layout.preferredHeight: 36
                radius: 18
                color: "#0B2140"
                Row {
                    id: liveRow
                    anchors.centerIn: parent
                    spacing: 8
                    Rectangle {
                        width: 8
                        height: 8
                        radius: 4
                        anchors.verticalCenter: parent.verticalCenter
                        color: "#6EE1A0"
                    }
                    Text {
                        text: "LIVE SESSION"
                        color: "#DCE9FF"
                        font.family: "Noto Sans Mono"
                        font.pixelSize: 11
                        font.letterSpacing: 1.4
                    }
                }
            }
        }

        Rectangle {
            Layout.fillWidth: true
            Layout.preferredHeight: 1
            color: "#B9D2F2"
        }

        Text {
            Layout.fillWidth: true
            text: "Four things worth knowing before you settle in."
            color: "#123B7A"
            font.family: "Noto Sans"
            font.pixelSize: 16
            font.weight: Font.DemiBold
        }

        GridLayout {
            Layout.fillWidth: true
            Layout.fillHeight: true
            columns: 2
            rowSpacing: 18
            columnSpacing: 18

            Repeater {
                model: root.cards

                Rectangle {
                    id: card
                    Layout.fillWidth: true
                    Layout.fillHeight: true
                    radius: 16
                    color: root.focusedCard === index ? "#FFFFFF" : "#FBFDFF"
                    border.width: root.focusedCard === index ? 2 : 1
                    border.color: root.focusedCard === index ? "#4DA3FF" : "#C7DCF7"

                    MouseArea {
                        anchors.fill: parent
                        hoverEnabled: true
                        onEntered: root.focusedCard = index
                        onClicked: {
                            root.focusedCard = index
                            root.runCard(index)
                        }
                    }

                    ColumnLayout {
                        anchors.fill: parent
                        anchors.margins: 22
                        spacing: 8

                        RowLayout {
                            Layout.fillWidth: true
                            spacing: 12

                            Rectangle {
                                Layout.preferredWidth: 34
                                Layout.preferredHeight: 34
                                radius: 17
                                color: "#E4EFFF"
                                Text {
                                    anchors.centerIn: parent
                                    text: index + 1
                                    color: "#2F6FDE"
                                    font.family: "Noto Sans Mono"
                                    font.pixelSize: 14
                                    font.weight: Font.DemiBold
                                }
                            }

                            Text {
                                Layout.fillWidth: true
                                text: modelData.title
                                color: "#071426"
                                font.family: "Noto Sans"
                                font.pixelSize: 17
                                font.weight: Font.DemiBold
                            }

                            Text {
                                text: "→"
                                color: root.focusedCard === index ? "#2F6FDE" : "#96B0D2"
                                font.family: "Noto Sans"
                                font.pixelSize: 20
                            }
                        }

                        Text {
                            Layout.fillWidth: true
                            Layout.fillHeight: true
                            text: modelData.detail
                            color: "#3B5B80"
                            font.family: "Noto Sans"
                            font.pixelSize: 13
                            wrapMode: Text.WordWrap
                            lineHeight: 1.25
                        }
                    }
                }
            }
        }

        RowLayout {
            Layout.fillWidth: true
            spacing: 18

            Text {
                Layout.fillWidth: true
                text: polarbear.installed
                      ? "Open this window again at any time with  polarbear welcome."
                      : "You are running the live image. Nothing here is permanent until you install."
                color: "#4A6B92"
                font.family: "Noto Sans"
                font.pixelSize: 12
            }

            Button {
                text: polarbear.live && !polarbear.installed ? "Install Polar Bear OS" : "Close"
                focus: true
                padding: 14
                font.family: "Noto Sans"
                font.pixelSize: 13
                font.weight: Font.DemiBold
                onClicked: {
                    if (polarbear.live && !polarbear.installed)
                        polarbear.run("konsole", ["-e", "polarbear-install"])
                    polarbear.quitApp()
                }
                background: Rectangle {
                    radius: 22
                    color: parent.pressed ? "#1F4E94" : (parent.hovered ? "#2F6FDE" : "#123B7A")
                }
                contentItem: Text {
                    text: parent.text
                    color: "#FFFFFF"
                    horizontalAlignment: Text.AlignHCenter
                    verticalAlignment: Text.AlignVCenter
                    font: parent.font
                }
            }
        }
    }

    Keys.onPressed: (event) => {
        if (event.key === Qt.Key_Escape) {
            polarbear.quitApp()
            event.accepted = true
        } else if (event.key === Qt.Key_Left || event.key === Qt.Key_Up) {
            root.focusedCard = (root.focusedCard + root.cards.length - 1) % root.cards.length
            event.accepted = true
        } else if (event.key === Qt.Key_Right || event.key === Qt.Key_Down || event.key === Qt.Key_Tab) {
            root.focusedCard = (root.focusedCard + 1) % root.cards.length
            event.accepted = true
        } else if (event.key === Qt.Key_Return || event.key === Qt.Key_Enter) {
            root.runCard(root.focusedCard)
            event.accepted = true
        } else if (event.key >= Qt.Key_1 && event.key <= Qt.Key_4) {
            root.focusedCard = event.key - Qt.Key_1
            event.accepted = true
        }
    }

    focus: true
    Component.onCompleted: forceActiveFocus()
}
