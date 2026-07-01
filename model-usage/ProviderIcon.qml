import QtQuick
import QtQuick.Effects
import qs.Commons
import qs.Widgets

Item {
    id: root

    property var pluginApi: null
    property var provider: null
    property string providerIconPath: provider?.providerIconPath ?? ""
    property string fallbackIcon: provider?.providerIcon ?? "ai"
    property color iconColor: Color.mPrimary
    property real pointSize: Style.fontSizeL
    property bool applyUiScale: true
    property real iconSize: applyUiScale
        ? Math.round(pointSize * Style.uiScaleRatio)
        : Math.round(pointSize)

    readonly property bool hasSvgIcon: pluginApi && providerIconPath !== ""
    readonly property bool showFallbackIcon: !hasSvgIcon || providerImage.status === Image.Error

    implicitWidth: iconSize
    implicitHeight: iconSize

    Image {
        id: providerImage
        anchors.fill: parent
        source: root.hasSvgIcon ? root.pluginApi.pluginDir + "/" + root.providerIconPath : ""
        sourceSize: Qt.size(width, height)
        fillMode: Image.PreserveAspectFit
        smooth: true
        mipmap: true
        visible: !root.showFallbackIcon

        layer.enabled: visible
        layer.effect: MultiEffect {
            colorization: 1.0
            colorizationColor: root.iconColor
        }
    }

    NIcon {
        anchors.centerIn: parent
        visible: root.showFallbackIcon
        icon: root.fallbackIcon || "ai"
        pointSize: root.pointSize
        applyUiScale: false
        color: root.iconColor
    }
}
