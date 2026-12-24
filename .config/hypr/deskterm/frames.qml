// Подложки мини-терминалов на рабочем столе: скругление, рамка, полупрозрачный фон.
// Сам текст рисуют прозрачные kitty поверх (см. start.sh). Размеры должны совпадать со start.sh.
import QtQuick
import Quickshell
import Quickshell.Wayland

ShellRoot {
    id: root
    readonly property var mainScreen: {
        for (const s of Quickshell.screens) if (s.name === Quickshell.env("DESKTERM_OUT")) return s;
        return Quickshell.screens[0];
    }
    component Frame: PanelWindow {
        property int px
        property int py
        screen: root.mainScreen
        anchors { top: true; left: true }
        margins { left: px; top: py }
        exclusionMode: ExclusionMode.Ignore
        WlrLayershell.layer: WlrLayer.Bottom
        WlrLayershell.namespace: "deskterm-frame"
        color: "transparent"
        mask: Region {}
        Rectangle {
            anchors.fill: parent
            radius: 14
            color: "#8c0d0816"
            border { width: 2; color: "#b3a66bff" }
        }
    }
    Frame { px: 62; py: 12; implicitWidth: 572; implicitHeight: 284 }
    Frame { px: 1824; py: 1044; implicitWidth: 724; implicitHeight: 384 }
}
