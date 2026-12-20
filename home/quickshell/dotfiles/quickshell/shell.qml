//@ pragma Env QS_NO_RELOAD_POPUP=1
//@ pragma Env QSG_RENDER_LOOP=threaded
//@ pragma Env QT_SCALE_FACTOR=1

import Quickshell;
import Quickshell.Io;
import "StatusBar";
import "Osd";
import "Notifications";
import "Launcher";

Scope {
    FileView {
        id: themeFile;
        path: Quickshell.env("HOME") + "/.theme/colors";
        blockLoading: true;
        watchChanges: true;

        function loadFile(): void {
            const lines = themeFile.text().split(/\r?\n/);

            for(const ln of lines) {
                if(!ln.includes("=")) {
                    continue;
                }

                const keyValue = ln.split(/=/);
                const value = "#" + keyValue[1].trim();

                switch(keyValue[0].trim()) {
                    case "background": theme.bgBase = value; break;
                    case "field": theme.bgSurface = value; break;
                    case "text": theme.textPrimary = value; break;
                    case "muted": theme.textMuted = value; break;
                    case "accent": theme.accentPrimary = value; break;
                }
            }

            reload();
            Quickshell.execDetached(["hyprctl", "reload",]);
        }

        onFileChanged: loadFile();
        onLoaded: loadFile();

        onLoadFailed: e => {
            console.log("Failed to load ~/.theme/colors, creating new one.");
            setText(
                "accent=fd77d7\n" +
                "background=141221\n" +
                "field=1e1d2f\n" +
                "text=ffffff\n" +
                "muted=464960"
            );
        }
    }

    property Theme theme: Theme {
        font: "JetBrainsMono Nerd Font";
        iconFont: "JetBrainsMono Nerd Font";
        fontSize: 12;
        iconFontSize: 15;
        bgBase: "#000000"; // background
        bgSurface: "#000000"; // field
        textPrimary: "#000000"; // text
        textMuted: "#000000"; // muted
        accentPrimary: "#000000"; // accent
    }

    id: root;

    StatusBar { theme: root.theme }
    Osd { theme: root.theme }
    NotificationPopup { theme: root.theme }
    Launcher { theme: root.theme }
}
