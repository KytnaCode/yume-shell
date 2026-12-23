import Quickshell
import Quickshell.Io
import QtQuick

/*!
 * \qmltype PathResolver
 * \brief Resolves paths to its absolute value.
 */
Item {
    id: root

    property string path

    property string out

    onPathChanged: {
        realpath.exec(["sh", "-c", `echo '${path}' | sed "s|~|${Quickshell.env("HOME")}|g" | xargs realpath`]);
    }

    property var process: Process {
        id: realpath
        running: true
        stdout: StdioCollector {
            onStreamFinished: {
                root.out = this.text.trim();
            }
        }
    }
}
