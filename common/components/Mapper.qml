import QtQuick
import Quickshell

//! \qmltype Mapper
//! \brief Converts QML model elements into other form without losing reactivity.
QtObject {
    id: root

    readonly property var values: variants.instances

    required property var model

    default property Component delegate

    readonly property var mapper: Variants {
        id: variants

        model: root.model

        delegate: root.delegate
    }
}
