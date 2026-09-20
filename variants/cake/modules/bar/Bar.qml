import Quickshell
import qs.common.model
import qs.variants.cake.palettes

PanelWindow { // qmllint disable uncreatable-type
    property Palette palette: CakePalette {} // qmllint disable unresolved-type

    implicitHeight: 30

    color: palette.base // qmllint disable unresolved-type

    anchors {
        left: true
        top: true
        right: true
    }
}
