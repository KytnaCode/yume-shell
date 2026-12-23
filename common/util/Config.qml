pragma Singleton
pragma ComponentBehavior: Bound

import QtQuick
import Quickshell
import Quickshell.Io

import qs.variants.cake as CAKE

/*!
 * \qmltype Config
 * \brief Load configuration for all variants.
*/
Singleton {
    id: root

    property alias cake: json.cake

    FileView {
        id: file

        printErrors: false

        // Which path is beign used.
        property int configIndex: 0

        // qmllint disable missing-property
        path: Quickshell.env("YUME_SHELL_DEV") == null ? Paths.configPaths[configIndex] : `${Quickshell.shellDir}/config.local.json`

        watchChanges: true
        onFileChanged: reload()

        onLoadFailed: {
            if (Quickshell.env("YUME_SHELL_DEV") != null) {
                return;
            }

            // Try next location.
            if (configIndex < Paths.configPaths.length - 1) { // qmllint disable missing-property
                configIndex++;
            }

            path = Paths.configPaths[configIndex]; // qmllint disable missing-property

            reload();

            waitForJob();
        }

        // when changes are made to properties in the adapter, save them
        onAdapterUpdated: writeAdapter()

        JsonAdapter { // qmllint disable unresolved-type
            id: json

            property CAKE.Config cake: CAKE.Config {}
        }
    }
}
