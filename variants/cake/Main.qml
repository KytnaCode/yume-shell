import Quickshell
import qs.variants.cake.modules.bar
import qs.variants.cake.modules.border

Scope {

    Border {
        topMargin: bar.implicitHeight
        borderThickness: 10
        borderRounding: 10
    }

    Bar {
        id: bar
    }
}
