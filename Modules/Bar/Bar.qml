import Quickshell
import qs.Common
import qs.Modules.Bar.Widgets

PanelWindow {
    anchors {
        left: true
        top: true
        right: true
    }
    implicitHeight: Theme.barHeight
    color: Theme.background

    FocusedWindow {
        anchors.centerIn: parent
    }
}
