pragma Singleton

import Quickshell;
import Quickshell.Io;
import QtQuick;

Singleton {
    property string formattedAppName;

    function format(name) {
        // Steam removed the steam_app_xxx class name :pensive:
        // if(name.startsWith("steam_app_")) {
        //     const id = /steam_app_([0-9]+)/.exec(name)[1];
        //     let path = `/home/colin/fs/alpha/steam/steamapps/appmanifest_${id}.acf`
        //     steamNameExtractor.exec(["cat", path]); 
        // }

        if(name.includes("-")) {
            name = name.split("-")[0]; // e.g. signal-desktop
        }

        if(name.includes(".")) {
            name = name.split(".").pop(); // e.g. org.gnome.SystemMonitor
        }

        formattedAppName = name;
    }

    // Process {
    //     id: steamNameExtractor;
    //     stdout: StdioCollector {
    //         onStreamFinished: {
    //             const match = /"name"\s+"([^"]+)"/.exec(text);
    //             if(match) {
    //                 formattedAppName = match[1];
    //             }
    //         }
    //     }
    // }
}
