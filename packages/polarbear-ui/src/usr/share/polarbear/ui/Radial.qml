// SPDX-License-Identifier: GPL-3.0-or-later
import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

Item {
    id: root

    readonly property int appCount: polarbear.apps.count
    readonly property int appsRevision: polarbear.apps.revision
    readonly property var selectedApp: {
        var revision = appsRevision
        return revision >= 0 ? polarbear.apps.get(root.selected) : ({})
    }
    property int selected: 0
    property string query: ""

    function moveSelection(delta) {
        if (appCount <= 0)
            return
        selected = (selected + delta + appCount) % appCount
    }

    function launchSelected() {
        if (appCount > 0) {
            polarbear.launch(selected)
        } else {
            polarbear.run("krunner", [])
        }
        polarbear.quitApp()
    }

    onAppCountChanged: {
        if (selected >= appCount)
            selected = Math.max(0, appCount - 1)
    }

    Rectangle {
        anchors.fill: parent
        gradient: Gradient {
            GradientStop { position: 0.0; color: "#08172C" }
            GradientStop { position: 0.55; color: "#0B2140" }
            GradientStop { position: 1.0; color: "#050F1D" }
        }
    }

    Rectangle {
        anchors.centerIn: parent
        width: parent.height * 1.15
        height: width
        radius: width / 2
        color: "#123B7A"
        opacity: 0.24
    }
    Rectangle {
        anchors.centerIn: parent
        width: parent.height * 0.82
        height: width
        radius: width / 2
        color: "#1B4C9B"
        opacity: 0.20
    }

    Repeater {
        model: 4
        Rectangle {
            anchors.centerIn: parent
            width: parent.height * (0.42 + index * 0.13)
            height: width
            radius: width / 2
            color: "transparent"
            border.width: 1
            border.color: polarbear.colorGlacier
            opacity: 0.10 - index * 0.012
        }
    }

    Repeater {
        model: 30
        Rectangle {
            width: index % 5 === 0 ? 3 : 2
            height: width
            radius: width / 2
            color: polarbear.colorFrost
            opacity: 0.10 + ((index * 37) % 45) / 100
            x: ((index * 137) % 100) / 100 * root.width
            y: ((index * 61) % 100) / 100 * root.height
        }
    }

    MouseArea {
        anchors.fill: parent
        onClicked: polarbear.quitApp()
    }

    Image {
        source: "file:///usr/share/polarbear/branding/wordmark.svg"
        width: 300
        height: 65
        fillMode: Image.PreserveAspectFit
        smooth: true
        x: 48
        y: 38
        opacity: 0.95
    }

    Row {
        anchors.right: parent.right
        anchors.rightMargin: 48
        anchors.top: parent.top
        anchors.topMargin: 44
        spacing: 18
        Text {
            text: "META + SPACE"
            color: polarbear.colorMuted
            font.family: "Noto Sans Mono"
            font.pixelSize: 12
            font.letterSpacing: 1.4
        }
        Text {
            text: "ESC TO CLOSE"
            color: polarbear.colorMuted
            font.family: "Noto Sans Mono"
            font.pixelSize: 12
            font.letterSpacing: 1.4
        }
    }

    Column {
        anchors.horizontalCenter: parent.horizontalCenter
        y: 56
        spacing: 6
        Text {
            id: clock
            anchors.horizontalCenter: parent.horizontalCenter
            color: polarbear.colorIce
            font.family: "Noto Sans"
            font.pixelSize: 54
            font.weight: Font.Light
            text: Qt.formatTime(new Date(), "HH:mm")
            Timer {
                interval: 1000
                running: true
                repeat: true
                onTriggered: clock.text = Qt.formatTime(new Date(), "HH:mm")
            }
        }
        Text {
            id: dateLabel
            anchors.horizontalCenter: parent.horizontalCenter
            color: polarbear.colorMuted
            font.family: "Noto Sans"
            font.pixelSize: 15
            text: Qt.formatDate(new Date(), "dddd, d MMMM")
            Timer {
                interval: 60000
                running: true
                repeat: true
                onTriggered: dateLabel.text = Qt.formatDate(new Date(), "dddd, d MMMM")
            }
        }
    }

    Item {
        id: appLayer
        anchors.fill: parent

        Repeater {
            model: polarbear.apps

            Item {
                id: delegate
                readonly property bool isSelected: root.selected === index
                readonly property int ring: index < 8 ? 0 : 1
                readonly property int ringIndex: ring === 0 ? index : index - 8
                readonly property int ringCount: ring === 0 ? Math.min(root.appCount, 8) : root.appCount - 8
                readonly property real angle: -Math.PI / 2
                    + (ring === 0
                       ? ringIndex * 2 * Math.PI / Math.max(1, ringCount)
                       : (ringIndex + 0.5) * 2 * Math.PI / Math.max(1, ringCount))
                readonly property real orbitRadius: Math.min(appLayer.width, appLayer.height) * (ring === 0 ? 0.285 : 0.435)

                width: 168
                height: 148
                x: appLayer.width / 2 + Math.cos(angle) * orbitRadius - width / 2
                y: appLayer.height / 2 + Math.sin(angle) * orbitRadius - height / 2
                scale: isSelected ? 1.12 : 0.96

                Behavior on scale {
                    NumberAnimation { duration: 130; easing.type: Easing.OutCubic }
                }

                Rectangle {
                    anchors.horizontalCenter: parent.horizontalCenter
                    y: 4
                    width: 88
                    height: 88
                    radius: 44
                    color: delegate.isSelected ? "#1F4E94" : "#122845"
                    border.width: delegate.isSelected ? 2 : 1
                    border.color: delegate.isSelected ? polarbear.colorAccent : "#2A4C7A"
                    opacity: delegate.isSelected ? 1.0 : 0.94
                }

                Rectangle {
                    anchors.horizontalCenter: parent.horizontalCenter
                    y: 0
                    width: 100
                    height: 100
                    radius: 50
                    color: "transparent"
                    border.width: 2
                    border.color: polarbear.colorGlacier
                    opacity: delegate.isSelected ? 0.55 : 0.0
                    Behavior on opacity { NumberAnimation { duration: 130 } }
                }

                Image {
                    anchors.horizontalCenter: parent.horizontalCenter
                    y: 18
                    width: 60
                    height: 60
                    source: "image://theme/" + (model.icon ? model.icon : "application-x-executable")
                    sourceSize.width: 96
                    sourceSize.height: 96
                    fillMode: Image.PreserveAspectFit
                    smooth: true
                    opacity: delegate.isSelected ? 1.0 : 0.88
                }

                Text {
                    anchors.horizontalCenter: parent.horizontalCenter
                    y: 102
                    width: 164
                    horizontalAlignment: Text.AlignHCenter
                    elide: Text.ElideRight
                    text: model.name
                    color: delegate.isSelected ? polarbear.colorIce : polarbear.colorFrost
                    opacity: delegate.isSelected ? 1.0 : 0.78
                    font.family: "Noto Sans"
                    font.pixelSize: 13
                    font.weight: delegate.isSelected ? Font.DemiBold : Font.Normal
                }

                MouseArea {
                    anchors.fill: parent
                    hoverEnabled: true
                    onEntered: root.selected = index
                    onClicked: {
                        root.selected = index
                        root.launchSelected()
                    }
                }
            }
        }
    }

    Column {
        anchors.centerIn: parent
        width: Math.min(520, root.width * 0.42)
        spacing: 10

        Text {
            anchors.horizontalCenter: parent.horizontalCenter
            width: parent.width
            horizontalAlignment: Text.AlignHCenter
            text: root.appCount > 0 ? root.selectedApp.name : "No applications found"
            color: polarbear.colorIce
            font.family: "Noto Sans"
            font.pixelSize: 24
            font.weight: Font.DemiBold
            elide: Text.ElideRight
        }

        Rectangle {
            anchors.horizontalCenter: parent.horizontalCenter
            width: parent.width
            height: 46
            radius: 23
            color: "#0B1D36"
            border.width: 1
            border.color: search.activeFocus ? polarbear.colorAccent : "#28466E"

            TextInput {
                id: search
                anchors.fill: parent
                anchors.leftMargin: 22
                anchors.rightMargin: 22
                verticalAlignment: TextInput.AlignVCenter
                color: polarbear.colorIce
                selectionColor: polarbear.colorPolar
                selectedTextColor: "#FFFFFF"
                font.family: "Noto Sans"
                font.pixelSize: 17
                focus: true
                clip: true
                onTextChanged: {
                    root.query = text
                    polarbear.apps.setFilter(text)
                }
                Keys.onPressed: (event) => {
                    if (event.key === Qt.Key_Escape) {
                        if (search.text.length > 0) {
                            search.text = ""
                        } else {
                            polarbear.quitApp()
                        }
                        event.accepted = true
                    } else if (event.key === Qt.Key_Up || event.key === Qt.Key_Left) {
                        root.moveSelection(-1)
                        event.accepted = true
                    } else if (event.key === Qt.Key_Down || event.key === Qt.Key_Right) {
                        root.moveSelection(1)
                        event.accepted = true
                    } else if (event.key === Qt.Key_Tab) {
                        root.moveSelection((event.modifiers & Qt.ShiftModifier) ? -1 : 1)
                        event.accepted = true
                    } else if (event.key === Qt.Key_Return || event.key === Qt.Key_Enter) {
                        root.launchSelected()
                        event.accepted = true
                    }
                }
            }

            Text {
                anchors.fill: parent
                anchors.leftMargin: 22
                verticalAlignment: Text.AlignVCenter
                text: "Type to search applications…"
                color: polarbear.colorMuted
                opacity: 0.75
                font.family: "Noto Sans"
                font.pixelSize: 17
                visible: search.text.length === 0
            }
        }

        Text {
            anchors.horizontalCenter: parent.horizontalCenter
            text: root.appCount > 0
                  ? (polarbear.apps.total > root.appCount
                     ? root.appCount + " of " + polarbear.apps.total + " — keep typing to narrow"
                     : root.appCount + " applications")
                  : "Press Enter to search everything with KRunner"
            color: polarbear.colorMuted
            font.family: "Noto Sans"
            font.pixelSize: 12
            opacity: 0.8
        }
    }

    Rectangle {
        anchors.horizontalCenter: parent.horizontalCenter
        anchors.bottom: parent.bottom
        anchors.bottomMargin: 34
        width: hintRow.implicitWidth + 44
        height: 40
        radius: 20
        color: "#0A1A30"
        border.width: 1
        border.color: "#1E3A5F"

        Row {
            id: hintRow
            anchors.centerIn: parent
            spacing: 20
            Text {
                text: "↑↓ navigate"
                color: polarbear.colorMuted
                font.family: "Noto Sans Mono"
                font.pixelSize: 11
            }
            Text {
                text: "↵ launch"
                color: polarbear.colorMuted
                font.family: "Noto Sans Mono"
                font.pixelSize: 11
            }
            Text {
                text: "esc close"
                color: polarbear.colorMuted
                font.family: "Noto Sans Mono"
                font.pixelSize: 11
            }
            Text {
                text: "type to filter"
                color: polarbear.colorMuted
                font.family: "Noto Sans Mono"
                font.pixelSize: 11
            }
        }
    }

    Component.onCompleted: search.forceActiveFocus()
}
