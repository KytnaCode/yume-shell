import QtQuick
import QtQuick.Layouts

//! \qmltype ThreeSlotRowLayout
//! \brief Three slot auto-sized row layout.
RowLayout {
    id: root

    //! \qmlproperty Item ThreeSlotRowLayout::slotLeft
    //! \brief Left slot contents
    property Item slotLeft

    //! \qmlproperty Item ThreeSlotRowLayout::slotCenter
    //! \brief Center slot contents
    property Item slotCenter

    //! \qmlproperty Item ThreeSlotRowLayout::slotRight
    //! \brief Right slot contents
    property Item slotRight

    anchors.fill: parent

    Slot {
        child: root.slotLeft
        implicitWidth: Math.max(child?.implicitWidth ?? 0, root.slotRight?.implicitWidth ?? 0)
    }

    Slot {
        child: root.slotCenter
        Layout.horizontalStretchFactor: 1
    }

    Slot {
        child: root.slotRight
        implicitWidth: Math.max(child?.implicitWidth ?? 0, root.slotLeft?.implicitWidth ?? 0)
    }

    component Slot: Rectangle {
        default required property Item child

        children: [child]

        Layout.alignment: Qt.AlignCenter
        Layout.fillHeight: true

        implicitWidth: child?.implicitWidth ?? 0
        color: "transparent"
    }
}
