import Quickshell;
import QtQuick;
import Quickshell.Wayland;
import QtQuick.Layouts;
import QtQuick.Controls;
import Quickshell.Io;

PanelWindow {
    property var theme;

    id: launcher;
    visible: false;
    implicitWidth: 400;
    implicitHeight: 300;
    color: "#50ff0000";
    WlrLayershell.keyboardFocus: WlrKeyboardFocus.Exclusive;

    function getScore(query: string, name: string): int {
        let nameIndex = 0;

        if(query === name) {
            return 0;
        }

        if(name.includes(query)) {
            return 1;
        }

        for(const chr of query) {
            let foundMatch = false;

            for(let i = nameIndex; i < name.length; i++) {
                if(name[i] === chr) {
                    nameIndex = i+1;
                    foundMatch = true;
                    break;
                }
            }

            if(!foundMatch) {
                return 3;
            }
        }

        return 2;
    }

    function launch(query: string): void {
        query = query.toLowerCase();

        if(query === "") {
            return;
        }

        let entries = DesktopEntries.applications.values.map(e => e).map(e => {
            return {
                id: e.id,
                name: e.name,
                command: e.command,
                score: getScore(query, e.name.toLowerCase()),
                exec: e.execute,
            };
        }).filter(e => e.score !== 2);

        entries.sort((a, b) => a.score - b.score);

        for(const e of entries) {
            console.log(`${e.score} ${e.name}`);
        }

        if(entries.length !== 0) {
            entries[0].exec();
        }
    }

    IpcHandler {
        target: "launcher";

        function toggle(): void {
            launcher.visible ^= true;
            searchInput.forceActiveFocus();
        }
    }

    ColumnLayout {
        implicitWidth: launcher.width;

        TextField {
            id: searchInput;
            visible: true;
            onAccepted: {
                launcher.visible = false;
                launch(text);
                text = "";
            }
            Layout.fillWidth: true;
            Layout.preferredHeight: 36;
            text: "";
            placeholderText: "Enter query...";
            placeholderTextColor: theme.textMuted;
            color: theme.textPrimary;
            font.family: theme.font;
            font.pixelSize: theme.fontSize;

            background: Rectangle {
                color: theme.bgBase;
                radius: 8;
            }
        }
    }
}
