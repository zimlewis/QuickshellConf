pragma ComponentBehavior: Bound
import Quickshell
import QtQuick
import "../../../Theme"


PanelWindow {
    property bool activating: false
    property var map: ({})
    property string activatingModule: ""
    property PanelWindow bar
    property bool enableAnimation: true

    id: popup
    visible: false
    color: "transparent"
    anchors { top: true; left: true }
    margins { top: 3; left: 10; right: 10 }

    onActivatingChanged: {
        if (activating) {
            console.log(1)
            popup.margins.top = 3
            rec.opacity = 0.5
        }
        else {
            console.log(2)
            popup.margins.top = -(bar.implicitHeight + bar.margins.top + popup.implicitHeight)
            rec.opacity = 0
        }
    }


    function isVisible() {
        return visible
    }

    function toggle(position, width, height, component, popupId) {
        if (activatingModule !== popupId) {
            open(position, width, height, component)
            activatingModule = popupId
        }
        else {
            close()
            activatingModule = ""
        }
    }

    function open(position, width, height, component) {
        const minLeft = bar.margins.left
        const maxLeft = bar.width + bar.margins.left - width
        const preferredPosition = Math.min(Math.max(position - width / 2  + bar.margins.left, minLeft), maxLeft);

        if (!activating) {
            popup.enableAnimation = false
            popup.margins.top = -(bar.implicitHeight + bar.margins.top + popup.implicitHeight)
        }
        
        margins.left = preferredPosition;

        if (!activating) {
            popup.enableAnimation = true
        }

        popup.implicitHeight = height
        popup.implicitWidth = width


        contentLoader.sourceComponent = component;

        activating = true
        visible = true
    }

    function close() {
        activating = false
    }
    // position it manually below the status bar

    Rectangle {
        id: rec
        antialiasing: true
        anchors.fill: parent
        color: Theme.backgroundSurface
        opacity: 0.5
        radius: 10

        Behavior on opacity {
            NumberAnimation {
                duration: 300
                easing.type: Easing.Linear
            }
        }
    }

    Text {
        visible: false
        id: debug
        color: Theme.foregroundPrimary
        anchors.fill: parent
    }

    Loader {
        id: contentLoader
        anchors.fill: parent
    }


    Behavior on margins.top {
        enabled: popup.enableAnimation
        NumberAnimation {
            duration: 300
            easing.type: Easing.OutCubic
        }
    }

    Behavior on margins.left {
        enabled: popup.enableAnimation
        NumberAnimation {
            duration: 300
            easing.type: Easing.OutCubic
        }
    }
}
