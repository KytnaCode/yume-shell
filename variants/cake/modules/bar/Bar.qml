pragma ComponentBehavior: Bound

import QtQuick
import Quickshell
import qs.common.model
import qs.variants.cake.palettes
import qs.common.components
import qs.variants.cake.modules.bar.widgets as W

//! \qmltype Bar
//! \brief Top bar component.
PanelWindow { // qmllint disable uncreatable-type
    id: root

    //! \qmlproperty Palette Bar::palette
    //! \brief Color palette.
    property Palette palette: CakePalette {} // qmllint disable unresolved-type

    //! \qmlproperty real Bar::margin
    //! \brief Border margins.
    property real vMargin: 5

    //! \qmlproperty real Bar::margin
    //! \brief Border margins.
    property real hMargin: 15

    implicitHeight: 30

    color: palette.base

    anchors {
        left: true
        top: true
        right: true
    }

    Item {
        id: content

        implicitWidth: root.width - root.hMargin * 2
        implicitHeight: root.height - root.vMargin * 2
        x: root.hMargin
        y: root.vMargin

        ThreeSlotRowLayout {
            slotCenter: W.Workspaces {}
            slotRight: W.Clock {}
        }
    }
}
