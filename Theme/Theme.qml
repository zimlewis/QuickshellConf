pragma Singleton
import "./"
import QtQuick

Item {

    property color backgroundPrimary: ColorScheme.crust
    property color backgroundSurface: ColorScheme.mantle
    property color backgroundInset: ColorScheme.base

    property color foregroundPrimary: ColorScheme.text
    property color foregroundSecondary: ColorScheme.subtext1
    property color foregroundMuted: ColorScheme.subtext0

    property color accentPrimary: ColorScheme.rosewater
    property color accentSecondary: ColorScheme.flamingo
    property color accentInverse: ColorScheme.mantle

    property color sematicSuccess: ColorScheme.green
    property color sematicWarning: ColorScheme.yellow
    property color sematicDanger: ColorScheme.red
    property color sematicInfo: ColorScheme.blue

    property color dividerDefault: ColorScheme.overlay2
    property color dividerStrong: ColorScheme.overlay1
    property color dividerRule: ColorScheme.overlay0

    property color interactiveHover: ColorScheme.pink
    property color interactiveActive: ColorScheme.mauve
    property color interactiveDisable: ColorScheme.overlay0

    property string fontFamily: "CaskaydiaMono Nerd Font"
}
