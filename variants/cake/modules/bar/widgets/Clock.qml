import QtQuick
import Quickshell
import Quickshell.Widgets
import qs.common.model
import qs.variants.cake.palettes

WrapperItem {
    id: root

    //! \qmlproperty Palette Workspaces::palette
    //! \brief Color palette.
    final property Palette palette: CakePalette {}

    anchors.centerIn: parent

    Text {
        text: Qt.formatDateTime(clock.date, "hh:mm   dddd, dd/MM")

        color: root.palette.subtext
    }

    SystemClock {
        id: clock

        precision: SystemClock.Minutes
    }
}
