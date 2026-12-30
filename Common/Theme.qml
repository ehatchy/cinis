pragma Singleton

import Quickshell
import QtQuick
import qs.Services

Singleton {
    readonly property color background: PywalService.background
    readonly property color foreground: PywalService.foreground

    readonly property real barHeight: 48
    readonly property real workspaceButtonWidth: 28
}
