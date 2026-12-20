pragma Singleton

import Quickshell;
import Quickshell.Io;
import QtQuick;

Singleton {
    id: vpnService;

    property string name: "ProtonVPN: loading...";
    property bool connected: false;
    property QtObject virtNetworkInterface: QtObject {
        property string name: vpnService.name;
        property bool connected: vpnService.connected;

        signal connectionFailed;

        function connect() {
            vpnService.connect();
        }

        function disconnect() {
            vpnService.disconnect();
        }
    }
    property bool updateTimerRunning: true;

    function connect() {
        connectionProc.exec(["protonvpn", "connect", "--p2p"]);
    }

    function disconnect() {
        connectionProc.exec(["protonvpn", "disconnect"]);
    }

    Process {
        id: statusProc;
        running: true;
        command: ["protonvpn", "status"];
        stdout: StdioCollector {
            onStreamFinished: {
                if(text.includes("Status: Connected")) {
                    connected = true;

                    for(const ln of text.split(/\r?\n/)) {
                        if(ln.includes("Server")) {
                            name = ln.trim().replace("Server", "ProtonVPN");
                        }
                    }
                }
                else {
                    name = "ProtonVPN: offline";
                    connected = false;
                }
            }
        }
    }

    Process {
        id: connectionProc;
    }

    Timer {
        interval: 5000;
        running: vpnService.updateTimerRunning;
        repeat: true;
        onTriggered: statusProc.running = true;
    }
}
