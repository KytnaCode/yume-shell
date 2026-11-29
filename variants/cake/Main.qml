import Quickshell
import qs.variants.cake.modules.bar
import qs.variants.cake.modules.border

Scope {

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
