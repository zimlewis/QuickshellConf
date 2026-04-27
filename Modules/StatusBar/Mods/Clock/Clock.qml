import Quickshell
import QtQuick
import QtQuick.Layouts
import QtQuick.Controls
import Qt5Compat.GraphicalEffects // Use QtGraphicalEffects 1.0 for Qt 5
import "./Inner"
import "../../../../Theme"
import "../"


BaseModule {
    id: clock
    implicitWidth: text.implicitWidth
    Layout.fillHeight: true



    Item {
        id: area
        anchors.fill: parent
        Text {
            text: Qt.formatDateTime(new Date(), "ddd HH:mm:ss")
            id: text
            horizontalAlignment: Text.AlignHCenter
            verticalAlignment: Text.AlignVCenter
            anchors.fill: parent
            color: Theme.accentPrimary
            font.family: Theme.fontFamily
        }

        Timer {
            interval: 1000
            running: true
            repeat: true
            onTriggered: text.text = Qt.formatDateTime(new Date(), "ddd HH:mm:ss")
        }
    }

    Component {
        id: clockPopup
        Popup {}
    }


    MouseArea {
        anchors.fill: parent
        acceptedButtons: Qt.LeftButton | Qt.RightButton

        onClicked: mouse => {
            if (mouse.button === Qt.LeftButton) {
                console.log("clicked")
                const middlePosition = area.mapToGlobal(0, 0).x + area.width / 2;
                pop(middlePosition, 300, 200, clockPopup, clock.popupId)
            } 
        }
    }

}
