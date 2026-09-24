pragma Singleton

import QtQuick
import Quickshell
import Quickshell.Hyprland
import qs.common.model

Singleton {
    readonly property var workspaces: internal.workspaces

    QtObject {
        id: internal

        property list<Workspace> workspaces: {
            return Hyprland.workspaces.values.map(w => ({
                        number: w.id,
                        focused: w.id === Hyprland.focusedWorkspace.id
                    }));
        }
    }
}
