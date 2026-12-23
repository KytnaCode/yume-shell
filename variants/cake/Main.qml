import QtQuick
import Quickshell
import qs.common.util as U
import qs.variants.cake.modules.bar
import qs.variants.cake.modules.border
import qs.variants.cake.modules.background

Scope {
    id: root

    Background {
        backgroundPath: U.Config.cake.wallpaper
    }

    Border {
        topMargin: bar.implicitHeight
        borderThickness: 0
        borderRounding: 16
        borderless: true // Perserve topbar rounding.
    }

    Bar {
        id: bar
    }
}
