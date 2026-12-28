import Quickshell
import QtQuick
import Niri

ShellRoot {
    Niri {
        id: niri
        Component.onCompleted: connect()

        onConnected: console.log("Connected to niri")
        onErrorOccurred: function(error) {
            console.error("Connection error:", error)
        }
    }

    PanelWindow {
        anchors {
            left: true
            top: true
            right: true
        }        

        Text {
            anchors.centerIn: parent
            text: niri.focusedWindow?.title ?? ""
        }
    }
}
