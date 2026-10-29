pragma ComponentBehavior: Bound

import QtQuick
import QtQuick.Layouts
import qs.common.services
import qs.common.model
import qs.variants.cake.palettes

//! \qmltype Workspaces
//! \brief Workspaces widget for top bar.
Rectangle {
    id: root

    //! \qmlproperty list<Workspace> Workspaces::workspaces
    //! \brief List of workspaces.
    //! \default Hyprland workspaces.
    readonly property list<Workspace> workspaces: HyprlandService.workspaces

    //! \qmlproperty real Workspaces::margin
    //! \brief Horizontal margins.
    readonly property real margin: 10

    //! \qmlproperty Palette Workspaces::palette
    //! \brief Color palette.
    final property Palette palette: CakePalette {}

    anchors.fill: parent

    radius: height / 2
    color: palette.mantle

    implicitWidth: 180

    function getWsSize() {
        return (root.implicitWidth - root.margin * 2) / root.workspaces.length - row.spacing - 5;
    }

    Item {
        anchors.centerIn: parent

        anchors.fill: parent
        anchors.leftMargin: root.margin
        anchors.rightMargin: root.margin

        RowLayout {
            id: row

            anchors.fill: parent

            Repeater {
                model: HyprlandService.workspaces

                delegate: Rectangle {
                    required property Workspace modelData

                    color: modelData.focused ? root.palette.primary : root.palette.surface0

                    radius: Layout.preferredHeight / 2

                    Layout.alignment: Qt.AlignCenter
                    Layout.preferredWidth: root.getWsSize()
                    Layout.preferredHeight: Layout.preferredWidth

                    Rectangle {
                        anchors.centerIn: parent

                        z: -1

                        color: root.palette.surface0

                        implicitWidth: parent.modelData.focused ? root.getWsSize() * 2.5 : 0
                        implicitHeight: implicitWidth

                        radius: implicitHeight / 2

                        opacity: 0.5
                    }
                }
            }
        }
    }
}
