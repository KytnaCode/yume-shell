pragma ComponentBehavior: Bound

import QtQuick
import QtQuick.Effects
import Quickshell
import Quickshell.Wayland
import qs.common.model
import qs.variants.cake.palettes

//! \qmltype Border
//! \brief Borders.
PanelWindow { // qmllint disable uncreatable-type
    id: root

    color: "transparent"

    //! \qmlproperty Palette Border::palette
    //! \brief Color palette to use.
    final readonly property Palette palette: CakePalette {}

    //! \qmlproperty real Border::topMargin
    //! \brief Top margin value.
    //! \default borderThickness.
    required property real topMargin

    //! \qmlproperty real Border::borderThickness
    //! \brief Border thickness.
    required property real borderThickness

    //! \qmlproperty real Border::borderRounding
    //! \brief Border radius.
    required property real borderRounding

    property bool borderless: false

    QtObject {
        id: internal

        readonly property real topMargin: root.topMargin ?? root.borderThickness
    }

    WlrLayershell.exclusionMode: ExclusionMode.Ignore

    anchors {
        left: true
        top: true
        right: true
        bottom: true
    }

    mask: Region {
        x: root.borderThickness
        y: internal.topMargin
        width: root.width - root.borderThickness * 2
        height: root.height - root.borderThickness - internal.topMargin
        intersection: Intersection.Xor
        item: mask
    }

    Rectangle {
        anchors.fill: parent
        color: root.palette.base

        layer.enabled: true
        layer.effect: MultiEffect {
            maskSource: mask
            maskEnabled: true
            maskInverted: true
            maskThresholdMin: 0.5
            maskSpreadAtMin: 1
        }
    }

    Item {
        id: mask

        anchors.fill: parent
        layer.enabled: true
        visible: false

        Rectangle {
            anchors.fill: parent

            anchors.margins: root.borderless ? undefined : root.borderThickness

            anchors.topMargin: internal.topMargin
            radius: root.borderless ? undefined : root.borderRounding
            topRightRadius: root.borderRounding
            topLeftRadius: root.borderRounding
        }
    }
}
