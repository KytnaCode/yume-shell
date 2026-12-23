pragma Singleton

import Quickshell
import QtQuick

/*!
 * \qmltype Paths
 * \briefs Contains some useful paths.
*/
Singleton {
    readonly property string home: Quickshell.env("HOME")
    readonly property string configHome: Quickshell.env("XDG_CONFIG_HOME") ?? `${home}/.config`
    readonly property list<string> configPaths: [`${configHome}/yume-shell/config.json`, "non-existing", `${Quickshell.shellDir}/config.json`]
}
