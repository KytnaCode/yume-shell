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
    property real margin: 5

    implicitHeight: 30

    color: palette.mantle

    anchors {
        left: true
        top: true
        right: true
    }

    Item {
        id: content

        implicitWidth: root.width - root.margin * 2
        implicitHeight: root.height - root.margin * 2
        x: root.margin
        y: root.margin

        ThreeSlotRowLayout {
            slotCenter: W.Workspaces {}
        }
    }
}
