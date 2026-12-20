import QtQuick;
import QtQuick.Controls;
import QtQuick.Layouts;
import Quickshell;
import Quickshell.Hyprland;
import Quickshell.Wayland;
import Quickshell.Networking;
import Quickshell.Io;

PanelWindow {
    id: shareMenu;

    required property var theme;
    property string nwName;
    property string nwPassword;
    property string nwQrCode;

    implicitWidth: 220;
    implicitHeight: 300
    color: "transparent";
    WlrLayershell.keyboardFocus: WlrKeyboardFocus.None;

    Process {
        id: nmcliCall;
        command: ["script", "-q", "-c", "nmcli device wifi show-password", "/dev/null"];
        stdout: StdioCollector {
            onStreamFinished: {
                const lines = text.split(/\r?\n/);
                let qr = "";

                for(const ln of lines) {
                    if(ln.includes("SSID")) {
                        nwName = ln.split(":")[1].trim();
                    }
                    else if(ln.includes("Password")) {
                        nwPassword = ln.split(":")[1].trim();
                    }
                    if(ln.includes("█") || ln.includes("▀")) {
                        // Strip ANSI
                        qr += ln.replace(/\s*[\u001b\u009b][[()#;?]*(?:[0-9]{1,4}(?:;[0-9]{0,4})*)?[0-9A-ORZcf-nqry=><]/g, "") + "\n";
                    }
                }

                nwQrCode = qr;
            }
        }
    }

    function fetchInfo() {
        nmcliCall.running = true;
    }

    Component.onCompleted: fetchInfo();

    Rectangle {
        anchors.fill: parent;
        color: theme.bgBase;
        radius: 12;
        border.width: 2;
        border.color: theme.bgSurface;

        ColumnLayout {
            anchors.centerIn: parent;

            Text {
                text: nwName;
                font.family: theme.font;
                font.pixelSize: theme.fontSize;
                color: theme.textMuted;
                Layout.alignment: Qt.AlignHCenter;
            }

            Rectangle {
                Layout.preferredHeight: 24;
                Layout.preferredWidth: pwText.width + 12;
                Layout.alignment: Qt.AlignHCenter;
                color: theme.bgSurface;
                radius: 12;

                Text {
                    id: pwText;
                    anchors.centerIn: parent;
                    text: nwPassword;
                    font.family: theme.font;
                    font.pixelSize: theme.fontSize;
                    color: theme.textPrimary;
                }
            }

            Rectangle {
                color: root.theme.bgSurface;
                implicitHeight: 2;
                Layout.fillWidth: true;
                Layout.leftMargin: -10;
                Layout.rightMargin: -10;
                Layout.topMargin: -4;
            }

            Text {
                Layout.bottomMargin: -16;
                color: theme.accentPrimary;
                font.family: theme.iconFont;
                font.pixelSize: 10;
                renderType: Text.NativeRendering;
                lineHeightMode: Text.FixedHeight;
                lineHeight: 12;
                text: nwQrCode;
            }

            Button {
                onClicked: shareMenu.visible = false;
                Layout.preferredHeight: 24;
                Layout.preferredWidth: 64;
                Layout.alignment: Qt.AlignHCenter;

                background: Rectangle {
                    color: theme.bgSurface;
                    radius: 12;
                }

                Text {
                    text: "Done";
                    anchors.centerIn: parent;
                    font.family: theme.font;
                    font.pixelSize: theme.fontSize;
                    color: theme.textPrimary;
                }
            }
        }
    }
}
