import QtQuick
import qs.Services
import qs.Common

Row {
    Repeater {
        model: NiriService.workspaces

        Rectangle {
            width: Theme.workspaceButtonWidth
            height: Theme.barHeight
            color: model.isFocused ? Theme.foreground : Theme.background

            Text {
                anchors.centerIn: parent
                text: model.name || model.index
                color: model.isFocused ? Theme.background : Theme.foreground
            }
        }
    }
}
