pragma Singleton

import Quickshell;
import QtQuick;
import Quickshell.Io

Singleton {
    id: root;

    readonly property string timeString: manualTimeStr !== "" ? manualTimeStr : Qt.formatDateTime(clock.date, "hh:mm:ss");
    readonly property string dateString: manualDateStr !== "" ? manualDateStr : Qt.formatDateTime(clock.date, "ddd dd/MM/yyyy");
    property string manualTimeStr: "";
    property string manualDateStr: "";

    SystemClock {
        id: clock;
        precision: SystemClock.Seconds;
    }

    IpcHandler {
        target: "time";

        function setTimeStr(value: string): void {
            root.manualTimeStr = value;
        }

        function setDateStr(value: string): void {
            root.manualDateStr = value;
        }

        function resetTimeStr(): void {
            root.manualTimeStr = "";
        }

        function resetDateStr(): void {
            root.manualDateStr = "";
        }
    }
}
