import QtQuick
import Quickshell
import qs.Common

Text {
    text: Qt.formatDateTime(clock.date, "hh:mm - yyyy-MM-dd")
    color: Theme.foreground

    SystemClock {
        id: clock
        precision: SystemClock.Minutes
    }
}
