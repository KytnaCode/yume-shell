pragma Singleton

import QtQuick
import Quickshell
import Quickshell.Hyprland
import qs.common.model

//! \qmltype HyprlandService
//! \brief Provides functions to interact with hyprland.
Singleton {
    id: root

    //! \qmlproperty Workspace HyprlandService::workspaces
    //! \brief An WM agnostic list of workspaces.
    readonly property list<Workspace> workspaces: internal.workspaces

    QtObject {
        id: internal

        function getComponent() {
            const module = "qs.common.model";
            const type = "Workspace";

            return Qt.createComponent(module, type, root);
        }

        readonly property Component ws: getComponent()

        property list<Workspace> workspaces: {
            return Hyprland.workspaces.values.map(w => ws.createObject(root, {
                    focused: w.id === Hyprland.focusedWorkspace.id,
                    number: w.id
                }));
        }
    }
}
