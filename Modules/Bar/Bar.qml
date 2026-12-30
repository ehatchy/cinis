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

    Clock {
        anchors {
            verticalCenter: parent.verticalCenter
            right: parent.right
        }
    }

    FocusedWindow {
        anchors.centerIn: parent
    }

    Workspaces {
        anchors {
            verticalCenter: parent.verticalCenter
            left: parent.left
        }
    }
}
