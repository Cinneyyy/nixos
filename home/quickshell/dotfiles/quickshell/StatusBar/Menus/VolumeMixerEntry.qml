import QtQuick;
import QtQuick.Layouts;
import QtQuick.Controls;
import Quickshell.Services.Pipewire;

Rectangle {
    required property PwNode node;
    required property var theme;
    required property int entryWidth;
    property string nameOverride: "";
    property var isMuted: node?.audio?.muted ?? true;

    id: mixerEntry;
    color: theme.bgSurface;
    radius: 8;
    Layout.preferredWidth: entryWidth;
    Layout.preferredHeight: 48;
    Layout.margins: -4;

    ColumnLayout {
        PwObjectTracker {
            objects: [ node ];
        }

        Label {
            text: {
                if(nameOverride != "") {
                    return nameOverride;
                }

                const app = node.properties["application.name"]
                    ?? (node.description != "" ? node.description : node.name);
                const media = node.properties["media.name"];

                return media != undefined ? `${app} - ${media}` : app;
            }
            elide: Text.ElideRight;
            Layout.maximumWidth: mixerEntry.width - 10;
            Layout.leftMargin: 4;
            Layout.topMargin: 4;
            Layout.bottomMargin: -2;
            font.family: theme.font;
            font.pixelSize: theme.fontSize;
            color: theme.textPrimary;
        }

        RowLayout {
            id: bottomRow;

            WheelHandler {
                acceptedDevices: PointerDevice.Mouse | PointerDevice.TouchPad;
                onWheel: wheel => {
                    if(node?.audio) {
                        let delta = wheel.angleDelta.y > 0 ? 0.01 : -0.01;

                        if(wheel.modifiers & Qt.ShiftModifier) {
                            delta *= 10;
                        }

                        node.audio.volume = Math.max(0, Math.min(1, node.audio.volume + delta));
                    }
                }
            }

            TapHandler {
                acceptedButtons: Qt.MiddleButton;
                onTapped: {
                    if(node?.audio) {
                        node.audio.muted ^= true;
                    }
                }
            }

            Label {
                Layout.preferredWidth: 20;
                Layout.leftMargin: 6;
                text: isMuted ? "󰖁" : "󰕾"
                font.family: theme.iconFont;
                font.pixelSize: theme.iconFontSize;
                color: isMuted ? theme.textMuted : theme.accentPrimary;

                MouseArea {
                    anchors.fill: parent;
                    cursorShape: Qt.PointingHandCursor;
                    acceptedButtons: Qt.LeftButton;
                    onClicked: {
                        if(node?.audio) {
                            node.audio.muted ^= true;
                        }
                    }
                }
            }

            Label {
                Layout.preferredWidth: 36;
                Layout.leftMargin: -2;
                text: {
                    `${Math.round((node?.audio?.volume ?? 0) * 100)}%`;
                }
                font.family: theme.font;
                font.pixelSize: theme.fontSize;
                color: isMuted ? theme.textMuted : theme.textPrimary;
            }

            Slider {
                Layout.preferredWidth: mixerEntry.width - 80;
                value: node?.audio?.volume ?? 0;
                onValueChanged: node.audio.volume = value;
                background: Rectangle {
                    anchors.left: parent.left;
                    anchors.right: parent.right;
                    anchors.verticalCenter: parent.verticalCenter;
                    height: 8;
                    radius: 4;
                    color: theme.bgBase;

                    Rectangle {
                        anchors.verticalCenter: parent.verticalCenter;
                        anchors.left: parent.left;
                        anchors.leftMargin: 2;
                        width: parent.width * parent.parent.visualPosition * (96 / 100);
                        height: 4;
                        radius: 2;
                        color: isMuted ? theme.textMuted : theme.accentPrimary;
                    }
                }
                handle: Rectangle {
                    x: parent.leftPadding + parent.visualPosition * (parent.availableWidth - width);
                    implicitWidth: 14;
                    implicitHeight: 14;
                    border.width: 2;
                    border.color: theme.bgBase;
                    anchors.verticalCenter: parent.verticalCenter;
                    color: isMuted ? theme.textMuted : theme.accentPrimary;
                    radius: 7;
                }
            }
        }
    }
}
