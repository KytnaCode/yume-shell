pragma Singleton

import QtQuick
import Quickshell
import Quickshell.Hyprland
import qs.common.model
import qs.common.components

//! \qmltype HyprlandService
//! \brief Provides functions to interact with hyprland.
Singleton {
    id: root

    //! \qmlproperty Workspace HyprlandService::workspaces
    //! \brief An WM agnostic list of workspaces.
    readonly property var workspaces: wsMapper.values

    Mapper {
        id: wsMapper

        model: Hyprland.workspaces.values

        Workspace {
            property HyprlandWorkspace modelData

            focused: modelData.focused
            number: modelData.id
        }
    }
}
