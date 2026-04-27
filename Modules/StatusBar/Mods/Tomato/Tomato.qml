pragma ComponentBehavior: Bound
import Quickshell.Io
import QtQuick
import QtQuick.Layouts
import "./Inner"
import "../../../../Theme"
import "../"

BaseModule {
    property string currentSession
    property string timeLeft




    id: tomatoTimer
    width: 100
    Layout.fillHeight: true


    Item {
        id: area
        anchors.fill: parent
        Text {
            horizontalAlignment: Text.AlignHCenter
            verticalAlignment: Text.AlignVCenter
            anchors.fill: parent
            id: text
            color: Theme.accentPrimary
            font.family: Theme.fontFamily
        }
    }

    Component {
        id: tomatoPopup
        Popup {
            currentSession: tomatoTimer.currentSession
            timeLeft: tomatoTimer.timeLeft
            onControlPress: {
                tomato.running = false
                tomato.running = true
            }
        }
    }


    MouseArea {
        anchors.fill: parent
        acceptedButtons: Qt.LeftButton

        onClicked: mouse => {
            if (mouse.button === Qt.LeftButton) {
                console.log("clicked")
                const middlePosition = area.mapToGlobal(0, 0).x + area.width / 2;
                pop(middlePosition, 300, 200, tomatoPopup, tomatoTimer.popupId)
            } 
        }
    }

    Process {
        id: tomato
        command: ["tomato", "current", "-f", "basic"]
        running: true

        stdout: SplitParser {
            onRead: data => {
                var p = data.trim().split(' ')
                text.text = p.length < 3
                    ? "POMO 25:00"
                    : "🍅 " + p[0].substring(0, 4).toUpperCase() + " " + p[1] + ":" + p[2];

                tomatoTimer.currentSession = p[0]
                tomatoTimer.timeLeft = p[1] + ":" + p[2];

            }
        }
    }
}
