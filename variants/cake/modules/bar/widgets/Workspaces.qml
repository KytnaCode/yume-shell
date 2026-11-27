pragma ComponentBehavior: Bound

import QtQuick
import QtQuick.Layouts
import Quickshell.Hyprland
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
        return (root.implicitWidth - root.margin * 2) / root.workspaces.length - row.spacing;
    }

    Item {
        anchors.fill: parent
        anchors.leftMargin: root.margin
        anchors.rightMargin: root.margin

        RowLayout {
            id: row

            anchors.fill: parent

            Repeater {
                model: Hyprland.workspaces.values

                delegate: Rectangle {
                    id: ws

                    required property HyprlandWorkspace modelData

                    property bool focused: modelData.focused

                    color: focused ? root.palette.primaryLight : root.palette.surface0

                    radius: Layout.preferredHeight / 2

                    Behavior on Layout.preferredWidth {
                        NumberAnimation {
                            duration: 100
                            easing: Easing.OutInSine
                        }
                    }

                    MouseArea {
                        anchors.centerIn: parent

                        width: root.getWsSize()
                        height: root.getWsSize()

                        onClicked: {
                            console.log("clicked");
                            Hyprland.dispatch(`hl.dsp.focus({ workspace = ${ws.modelData.id} })`);
                        }
                    }

                    // NumberAnimation
                    Layout.alignment: Qt.AlignCenter
                    Layout.preferredWidth: root.getWsSize() * (ws.focused ? 1 : 0.6)
                    Layout.preferredHeight: root.getWsSize() * (ws.focused ? 1 : 0.5)
                }
            }
        }
    }
}
