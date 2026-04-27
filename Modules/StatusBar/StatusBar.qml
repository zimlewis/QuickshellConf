import Quickshell
import Quickshell.Io
import QtQuick
import QtQuick.Layouts
import "./Mods/Tomato"
import "./Mods/Clock"
import "../../Theme"
import "./Inner"

PanelWindow {
    readonly property color background: "#1a1b26"
    readonly property color foreground: "#1e2030"
    readonly property color highlight:  "#d1beb0"
    readonly property color empty:      "#dddbf1"
    readonly property string fontFamily: "CaskaydiaMono Nerd Font"

    id: statusBar
    color: "transparent"
    implicitHeight: 30
    margins {
        left: 10
        right: 10
        top: 5
    }

    anchors {
        top: true
        left: true
        right: true
    }

    Rectangle {
        id: usableArea
        anchors.fill: parent
        radius: 10
        opacity: 0.5
        color: Theme.backgroundPrimary
    }



    Item {
        id: inner
        anchors.fill: parent
        anchors.leftMargin: 10
        anchors.rightMargin: 10



        RowLayout {
            anchors.fill: parent
            spacing: 10

            Item {
                id: leftWidget
                Layout.fillHeight: true
                Layout.preferredWidth: Math.max(leftWidget.implicitWidth, rightWidget.implicitWidth)
                implicitWidth: leftInner.implicitWidth  // RowLayout handles the rest

                // Module for left widget go here
                RowLayout {
                    id: leftInner
                    anchors.fill: parent
                    spacing: 4
                    anchors.margins: 0

                    Clock {                       
                        popupId: "clock"
                        onPop: (position, width, height, component, popupId) => {
                            popup.toggle(position, width, height, component, popupId)
                        }
                    }
                }
            }

            Item {
                id: centerWidger
                Layout.fillWidth: true
                Layout.fillHeight: true


                // Module for center widget go here
                RowLayout {
                    id: centerInner
                    spacing: 4
                    anchors.margins: 0
                    anchors.top: parent.top
                    anchors.bottom: parent.bottom
                    anchors.horizontalCenter: parent.horizontalCenter
                }
            }

            Item {
                id: rightWidget
                Layout.fillHeight: true
                Layout.preferredWidth: Math.max(leftWidget.implicitWidth, rightWidget.implicitWidth)
                implicitWidth: rightInner.implicitWidth


                // Module for right widget go here
                RowLayout {
                    id: rightInner
                    anchors.fill: parent
                    spacing: 4
                    anchors.margins: 0
                    Tomato {
                        popupId: "tomato"
                        onPop: (position, width, height, component, popupId) => {
                            popup.toggle(position, width, height, component, popupId)
                        }
                    }
                }
            }
        }
    }
    StatusPopup {
        id: popup
        bar: statusBar
    }
}
