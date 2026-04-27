import Quickshell.Io
import QtQuick
import QtQuick.Layouts

Item {
    property string popupId: undefined

    signal pop(position: double, width: double, height: double, component: Component, popupId: string)
}
