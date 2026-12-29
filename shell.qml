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
        implicitHeight: 30

        Text {
            anchors.centerIn: parent
            text: niri.focusedWindow?.title ?? ""
        }

        Row {
            anchors {
                left: parent.left
                verticalCenter: parent.verticalCenter
            }
            Row {
                Repeater {
                    model: niri.workspaces

                    Rectangle {
                        width: 30
                        height: 20

                        Text {
                            anchors.centerIn: parent
                            text: model.name || model.index
                        }

                        MouseArea {
                            anchors.fill: parent
                            onClicked: niri.focusWorkspaceById(model.id)
                        }
                    }
                }
            }
        }

        SystemClock {
            id: clock
            precision: SystemClock.Minutes
        }

       Text {
            anchors.verticalCenter: parent.verticalCenter
            anchors.right: parent.right
            text: Qt.formatDateTime(clock.date, "hh:mm - yyyy-MM-dd")
        }
    }
}
