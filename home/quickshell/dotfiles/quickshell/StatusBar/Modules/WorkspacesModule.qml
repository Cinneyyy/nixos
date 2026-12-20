import Quickshell;
import QtQuick;
import QtQuick.Layouts;
import Quickshell.Hyprland;
import Quickshell.Widgets;
import Quickshell.Services.SystemTray;
import Quickshell.Io;
import Quickshell.Services.Mpris;
import Quickshell.Services.Pipewire;

Rectangle {
    required property var screen;
    property color iconColor: root.theme.accentPrimary;

    id: workspace;
    height: 24;
    width: row.width;
    radius: 12;
    color: root.theme.bgSurface;

    Row {
        id: row;
        spacing: 4;

        Repeater {
            model: Hyprland.workspaces;

            Rectangle {
                required property var modelData;
                readonly property bool focused: {
                    const values = Hyprland.monitors.values;

                    for(let i = 0; i < values.length; i++) {
                        const active = values[i].activeWorkspace;
                        if(active.id === modelData.id && active.monitor.name === workspace.screen.name) {
                            return true;
                        }
                    }

                    return false;
                }

                width: focused ? 32 : 24;
                height: 24;
                radius: 12;
                color: focused ? workspace.iconColor : root.theme.bgSurface;

                Behavior on color {
                    ColorAnimation {
                        duration: 150;
                    }
                }

                Text {
                    anchors.centerIn: parent;
                    text: modelData.id;
                    color: focused ? root.theme.bgSurface : root.theme.textPrimary;
                    font.pixelSize: theme.fontSize;
                    font.family: theme.font;
                    font.bold: focused;
                }

                MouseArea {
                    anchors.fill: parent;
                    cursorShape: Qt.PointingHandCursor;
                    onClicked: modelData.activate();
                }

                Behavior on width {
                    NumberAnimation {
                        duration: 150;
                    }
                }
            }
        }
    }
}
