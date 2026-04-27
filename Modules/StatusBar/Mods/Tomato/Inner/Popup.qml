import Quickshell
import Quickshell.Io
import QtQuick
import QtQuick.Layouts
import QtQuick.Controls
import "../../../../../Theme"


Item {
    property string currentSession
    property string timeLeft

    signal controlPress()

    id: root
    anchors.fill: parent
    anchors.leftMargin: 10
    anchors.rightMargin: 10
    anchors.topMargin: 10
    anchors.bottomMargin: 10

    ColumnLayout {
        anchors.fill: parent


        spacing: 10


        // Change tomato session time
        RowLayout {
            Layout.fillWidth: true
            Layout.fillHeight: true

            // Short break
            Item {
                Layout.fillWidth: true
                Layout.fillHeight: true

                Rectangle {
                    anchors.fill: parent
                    anchors.leftMargin: 5
                    anchors.rightMargin: 5
                    color: Theme.backgroundInset
                    border.width: 0.5
                    border.color: Qt.rgba(
                        Theme.dividerDefault.r,
                        Theme.dividerDefault.g,
                        Theme.dividerDefault.b,
                        0.5
                    )
                    radius: 10
                }

                MouseArea {
                    anchors.fill: parent
                    onClicked: cmd.exec(["tomato", "change", "short"])
                }


                Text {
                    anchors.fill: parent
                    horizontalAlignment: Text.AlignHCenter
                    verticalAlignment: Text.AlignVCenter
                    color: Theme.foregroundPrimary
                    font.family: Theme.fontFamily
                    text: " S.Break"
                }
            }

            Item {
                Layout.fillWidth: true
                Layout.fillHeight: true

                Rectangle {
                    anchors.fill: parent
                    anchors.leftMargin: 5
                    anchors.rightMargin: 5
                    color: Theme.backgroundInset
                    border.width: 0.5
                    border.color: Qt.rgba(
                        Theme.dividerDefault.r,
                        Theme.dividerDefault.g,
                        Theme.dividerDefault.b,
                        0.5
                    )
                    radius: 10
                }

                MouseArea {
                    anchors.fill: parent
                    onClicked: cmd.exec(["tomato", "change", "pomodoro"])
                }


                Text {
                    anchors.fill: parent
                    horizontalAlignment: Text.AlignHCenter
                    verticalAlignment: Text.AlignVCenter
                    color: Theme.foregroundPrimary
                    font.family: Theme.fontFamily
                    text: " Pomo"
                }
            }

            Item {
                Layout.fillWidth: true
                Layout.fillHeight: true

                Rectangle {
                    anchors.fill: parent
                    anchors.leftMargin: 5
                    anchors.rightMargin: 5
                    color: Theme.backgroundInset
                    border.width: 0.5
                    border.color: Qt.rgba(
                        Theme.dividerDefault.r,
                        Theme.dividerDefault.g,
                        Theme.dividerDefault.b,
                        0.5
                    )
                    radius: 10
                }

                MouseArea {
                    anchors.fill: parent
                    onClicked: cmd.exec(["tomato", "change", "long"])
                }


                Text {
                    anchors.fill: parent
                    horizontalAlignment: Text.AlignHCenter
                    verticalAlignment: Text.AlignVCenter
                    color: Theme.foregroundPrimary
                    font.family: Theme.fontFamily
                    text: " L.Break"
                }
            }
        }

        // Indicator
        RowLayout {
            Layout.fillWidth: true
            Layout.fillHeight: true


            // Current session
            Item {
                Layout.fillWidth: true
                Layout.fillHeight: true
                Text {
                    anchors.fill: parent
                    horizontalAlignment: Text.AlignHCenter
                    verticalAlignment: Text.AlignVCenter
                    color: Theme.accentPrimary
                    font.family: Theme.fontFamily
                    font.pointSize: 24

                    text: root.currentSession.substring(0, 4).toUpperCase()
                }
            }

            // Time left
            Item {
                Layout.fillWidth: true
                Layout.fillHeight: true

                Text {
                    anchors.fill: parent
                    horizontalAlignment: Text.AlignHCenter
                    verticalAlignment: Text.AlignVCenter
                    color: Theme.accentPrimary
                    font.family: Theme.fontFamily
                    font.pointSize: 24

                    text: root.timeLeft
                }
            }
        }

        Item {
            Layout.fillWidth: true
            Layout.fillHeight: true

            Rectangle {
                anchors.fill: parent
                anchors.leftMargin: 5
                anchors.rightMargin: 5
                color: Theme.accentPrimary
                radius: 10
            }

            MouseArea {
                anchors.fill: parent
                onClicked: cmd.exec(["tomato", "start"])
            }


            Text {
                anchors.fill: parent
                horizontalAlignment: Text.AlignHCenter
                verticalAlignment: Text.AlignVCenter
                color: Theme.accentInverse
                font.family: Theme.fontFamily
                text: ""
            }
        }

        // Player like
        RowLayout {
            Layout.fillWidth: true
            Layout.fillHeight: true


            // Previous phase
            Item {
                Layout.fillWidth: true
                Layout.fillHeight: true

                Item {
                    anchors.fill: parent

                    Text {
                        anchors.fill: parent
                        horizontalAlignment: Text.AlignHCenter
                        verticalAlignment: Text.AlignVCenter
                        color: Theme.accentPrimary
                        font.family: Theme.fontFamily
                        text: ""
                    }

                    MouseArea {
                        anchors.fill: parent
                        onClicked: cmd.exec(["tomato", "switch", "down"])
                    }
                }
            }
            // Stop timer
            Item {
                Layout.fillWidth: true
                Layout.fillHeight: true

                Item {
                    anchors.fill: parent

                    Text {
                        anchors.fill: parent
                        horizontalAlignment: Text.AlignHCenter
                        verticalAlignment: Text.AlignVCenter
                        color: Theme.accentPrimary
                        font.family: Theme.fontFamily
                        text: ""
                    }

                    MouseArea {
                        anchors.fill: parent
                        onClicked: cmd.exec(["tomato", "stop"])
                    }
                }
            }
            // Next phase
            Item {
                Layout.fillWidth: true
                Layout.fillHeight: true

                Item {
                    anchors.fill: parent
                   
                    Text {
                        anchors.fill: parent
                        horizontalAlignment: Text.AlignHCenter
                        verticalAlignment: Text.AlignVCenter
                        color: Theme.accentPrimary
                        font.family: Theme.fontFamily
                        text: ""
                    }

                    MouseArea {
                        anchors.fill: parent
                        onClicked: cmd.exec(["tomato", "switch", "up"])
                    }
                }
            }
        }

        Process {
            id: cmd
            
            onRunningChanged: {
                if (!running) {
                    root.controlPress()
                }
            }
        }
    }
}

