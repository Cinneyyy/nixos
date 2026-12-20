import QtQuick;
import QtQuick.Layouts;
import QtQuick.Controls;
import Quickshell.Networking;

Rectangle {
    required property var nw;
    required property var theme;
    required property int entryWidth;
    required property var window;
    property string nameOverride: "";
    property var shareMenu;
    readonly property bool nwNotNull: nw !== null && nw !== undefined;

    id: nwEntry;
    color: theme.bgSurface;
    radius: 8;
    Layout.preferredWidth: entryWidth;
    Layout.preferredHeight: 52;
    Layout.margins: -4;

    ColumnLayout {
        anchors.fill: parent;

        Text {
            text: nameOverride != ""
                ? nameOverride
                : nw?.name ?? "";
            elide: Text.ElideRight;
            Layout.maximumWidth: nwEntry.width - 10;
            Layout.leftMargin: 4;
            Layout.topMargin: 4;
            Layout.bottomMargin: -2;
            font.family: theme.font;
            font.pixelSize: theme.fontSize;
            color: theme.textPrimary;
        }

        RowLayout {
            Layout.preferredWidth: parent.width;

            Button {
                visible: nw?.connected ?? false;
                onClicked: nw?.disconnect();
                Layout.leftMargin: 4;
                Layout.bottomMargin: 2;
                Layout.preferredHeight: 24;
                Layout.preferredWidth: 84;

                background: Rectangle {
                    color: theme.bgBase;
                    radius: 8;
                }

                Text {
                    text: "Disconnect";
                    anchors.centerIn: parent;
                    font.family: theme.font;
                    font.pixelSize: theme.fontSize;
                    color: theme.textPrimary;
                }
            }
            Button {
                visible: (nw?.connected ?? false) && nw instanceof WifiNetwork;
                onClicked: nw?.forget();
                Layout.bottomMargin: 2;
                Layout.preferredHeight: 24;
                Layout.preferredWidth: 56;
                Layout.leftMargin: -4;

                background: Rectangle {
                    color: theme.bgBase;
                    radius: 8;
                }

                Text {
                    text: "Forget";
                    anchors.centerIn: parent;
                    font.family: theme.font;
                    font.pixelSize: theme.fontSize;
                    color: theme.textPrimary;
                }
            }
            Button {
                visible: (nw?.connected ?? false) && nw instanceof WifiNetwork;
                onClicked: {
                    if(shareMenu !== null && shareMenu !== undefined) {
                        shareMenu.visible ^= true;
                        shareMenu.fetchInfo();
                    }
                }
                Layout.bottomMargin: 2;
                Layout.preferredHeight: 24;
                Layout.preferredWidth: 56;

                background: Rectangle {
                    color: theme.bgBase;
                    radius: 8;
                }

                Text {
                    text: "Share";
                    anchors.centerIn: parent;
                    font.family: theme.font;
                    font.pixelSize: theme.fontSize;
                    color: theme.textPrimary;
                }
            }

            Button {
                visible: !(nw?.connected ?? false) && !pwInput.visible;
                onClicked: nw?.connect();
                Layout.leftMargin: 4;
                Layout.bottomMargin: 2;
                Layout.preferredHeight: 24;
                Layout.preferredWidth: 64;

                Connections {
                    target: nw;

                    function onConnectionFailed(reason)  {
                        if(reason === ConnectionFailReason.NoSecrets) {
                            window.keyboardClients++;
                            pwInput.visible = true;
                            pwInput.text = "";
                        }
                    }
                }

                background: Rectangle {
                    color: theme.bgBase;
                    radius: 8;
                }

                Text {
                    text: "Connect";
                    anchors.centerIn: parent;
                    font.family: theme.font;
                    font.pixelSize: theme.fontSize;
                    color: theme.textPrimary;
                }
            }
            TextField {
                id: pwInput;
                visible: false;
                onAccepted: {
                    visible = false;
                    nw?.connectWithPsk(text);
                    window.keyboardClients--;
                    spinner.visible = true;
                    text = "";
                }
                Layout.leftMargin: 4;
                Layout.bottomMargin: 2;
                Layout.preferredHeight: 24;
                Layout.preferredWidth: 190;
                text: "";
                placeholderText: "Enter password…";
                placeholderTextColor: theme.textMuted;
                color: theme.textPrimary;
                font.family: theme.font;
                font.pixelSize: theme.fontSize;
                passwordCharacter: "*";
                echoMode: showPwToggle.showPw ? TextInput.Normal : TextInput.Password;

                background: Rectangle {
                    color: theme.bgBase;
                    radius: 8;
                }
            }

            Button {
                property bool showPw: false;

                id: showPwToggle;
                visible: pwInput.visible;
                Layout.preferredWidth: 24;
                Layout.preferredHeight: 24;

                onClicked: showPw ^= true;
                background: null;

                Text {
                    text: parent.showPw ? "" : "";
                    color: theme.accentPrimary;
                    font.family: theme.iconFont;
                    font.pixelSize: theme.iconFontSize - 1;
                    anchors.centerIn: parent;
                }
            }

            Label {
                visible: nw?.stateChanging ?? false;
                text: "";
                color: theme.accentPrimary;
                font.family: theme.iconFont;
                font.pixelSize: theme.iconFontSize + 4;
                Layout.alignment: Qt.AlignVCenter | Qt.AlignRight;
                Layout.rightMargin: 12;

                SequentialAnimation on text {
                    loops: Animation.Infinite;

                    PropertyAnimation {
                        to: "";
                        duration: 100;
                    }
                    PropertyAnimation {
                        to: "";
                        duration: 100;
                    }
                    PropertyAnimation {
                        to: "";
                        duration: 100;
                    }
                    PropertyAnimation {
                        to: "";
                        duration: 100;
                    }
                    PropertyAnimation {
                        to: "";
                        duration: 100;
                    }
                    PropertyAnimation {
                        to: "";
                        duration: 100;
                    }
                }
            }
        }
    }
}
