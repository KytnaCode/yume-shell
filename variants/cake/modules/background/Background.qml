import Quickshell
import QtQuick
import qs.common.components

/*!
 * \qmltype Background
 * \brief Load a background from a path.
 *
 * TODO: Support animated backgrounds.
 */
PanelWindow { // qmllint disable uncreatable-type
    id: root

    property string backgroundPath

    anchors {
        top: true
        left: true
        right: true
        bottom: true
    }

    aboveWindows: false

    color: "transparent"

    PathResolver {
        id: pathResolver

        path: root.backgroundPath
    }

    Image {
        anchors.fill: parent

        source: pathResolver.out
    }
}
