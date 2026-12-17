// SPDX-License-Identifier: GPL-3.0-or-later
import QtQuick

Rectangle {
    id: root
    color: "#071426"

    // Plasma sets this property as the session starts.
    property int stage

    Image {
        anchors.fill: parent
        source: "images/background.jpg"
        fillMode: Image.PreserveAspectCrop
        smooth: true
        opacity: 0.92
    }

    Rectangle {
        anchors.fill: parent
        gradient: Gradient {
            GradientStop { position: 0.0; color: "#07142666" }
            GradientStop { position: 0.55; color: "#07142633" }
            GradientStop { position: 1.0; color: "#071426CC" }
        }
    }

    Column {
        anchors.centerIn: parent
        spacing: 8

        Image {
            anchors.horizontalCenter: parent.horizontalCenter
            source: "images/logo.png"
            sourceSize.width: 180
            sourceSize.height: 180
            width: 180
            height: 180
            fillMode: Image.PreserveAspectFit
            smooth: true
        }

        Text {
            anchors.horizontalCenter: parent.horizontalCenter
            text: "POLAR BEAR OS"
            color: "#F4F8FF"
            font.family: "Noto Sans"
            font.pixelSize: 28
            font.weight: Font.DemiBold
            font.letterSpacing: 5
        }

        Text {
            anchors.horizontalCenter: parent.horizontalCenter
            text: "A calmer way to compute"
            color: "#8FC2FF"
            font.family: "Noto Sans"
            font.pixelSize: 13
            font.letterSpacing: 1.2
        }

        Row {
            anchors.horizontalCenter: parent.horizontalCenter
            topPadding: 22
            spacing: 9

            Repeater {
                model: 3

                Rectangle {
                    width: 7
                    height: 7
                    radius: 3.5
                    color: "#4DA3FF"
                    opacity: 0.25

                    SequentialAnimation on opacity {
                        loops: Animation.Infinite
                        running: true
                        PauseAnimation { duration: index * 180 }
                        NumberAnimation { to: 1.0; duration: 420; easing.type: Easing.InOutQuad }
                        NumberAnimation { to: 0.25; duration: 420; easing.type: Easing.InOutQuad }
                        PauseAnimation { duration: (2 - index) * 180 }
                    }
                }
            }
        }
    }
}
