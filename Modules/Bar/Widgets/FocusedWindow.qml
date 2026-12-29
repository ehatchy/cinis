import QtQuick
import qs.Common
import qs.Services

Text {
    text: NiriService.focusedWindow?.title ?? ""
    color: Theme.foreground
}
