pragma Singleton

import Quickshell
import QtQuick
import Niri

Singleton {
    readonly property var workspaces: niri.workspaces
    readonly property var focusedWindow: niri.focusedWindow

    Niri {
        id: niri
        Component.onCompleted: connect()

        onErrorOccurred: function(error) {
        }
    }
}
