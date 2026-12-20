import QtQuick;
import Quickshell.Services.Pipewire;

Rectangle {
    property color iconColor: root.theme.accentPrimary;
    required property var volumeMixer;

    height: 24;
    width: volContent.width + 12;
    radius: 12;
    color: root.theme.bgSurface;

    PwObjectTracker {
        objects: [Pipewire.defaultAudioSink, Pipewire.defaultAudioSource];
    }

    Row {
        id: volContent;
        anchors.centerIn: parent;
        spacing: 6;

        TapHandler {
            acceptedButtons: Qt.RightButton;
            onTapped: volumeMixer.visible ^= true;
        }

        Row {
            anchors.verticalCenter: parent.verticalCenter;
            spacing: 6;

            Text {
                id: sinkIcon;
                text: {
                    const sink = Pipewire.defaultAudioSink;
                    if(!sink || !sink.audio || sink.audio.muted || sink.audio.volume <= 0) {
                        return "󰖁";
                    }

                    return "󰕾";
                }
                color: {
                    const sink = Pipewire.defaultAudioSink;
                    if(!sink || !sink.audio || sink.audio.muted) {
                        return root.theme.textMuted;
                    }

                    return iconColor;
                }
                font.pixelSize: theme.iconFontSize;
                font.family: theme.iconFont;
            }

            Text {
                id: sinkText;
                anchors.verticalCenter: parent.verticalCenter
                text: {
                    const sink = Pipewire.defaultAudioSink;
                    if(!sink || !sink.audio) {
                        return "-";
                    }

                    return Math.round(sink.audio.volume * 100) + "%";
                }
                color: {
                    const sink = Pipewire.defaultAudioSink;
                    if(!sink || !sink.audio || sink.audio.muted) {
                        return root.theme.textMuted;
                    }

                    return root.theme.textPrimary;
                }
                font.pixelSize: theme.fontSize;
                font.family: theme.font;

                MouseArea {
                    anchors.fill: parent;
                    cursorShape: Qt.PointingHandCursor;
                    acceptedButtons: Qt.LeftButton;
                    onClicked: {
                        const sink = Pipewire.defaultAudioSink;
                        if(sink && sink.audio) {
                            sink.audio.muted ^= true;
                        }
                    }
                    onWheel: (wheel) => {
                        const sink = Pipewire.defaultAudioSink;
                        if(!sink || !sink.audio) {
                            return;
                        }

                        let delta = wheel.angleDelta.y > 0 ? 0.01 : -0.01;
                        if(wheel.modifiers & Qt.ShiftModifier) {
                            delta *= 10;
                        }

                        sink.audio.volume = Math.max(0, Math.min(1, sink.audio.volume + delta));
                    }
                }
            }
        }

        Seperator { }

        Row {
            id: micRow;
            anchors.verticalCenter: parent.verticalCenter;
            spacing: 6;

            Text {
                anchors.verticalCenter: parent.verticalCenter;
                text: {
                    const source = Pipewire.defaultAudioSource;

                    if(!source || !source.audio || source.audio.muted || source.audio.volume <= 0) return "󰍭";
                    return "󰍬";
                }
                color: {
                    const source = Pipewire.defaultAudioSource;
                    if(!source || !source.audio || source.audio.muted) return root.theme.textMuted;
                    return iconColor;
                }
                font.pixelSize: theme.iconFontSize;
                font.family: theme.iconFont;
            }

            Text {
                anchors.verticalCenter: parent.verticalCenter;
                text: {
                    const source = Pipewire.defaultAudioSource;
                    if(!source || !source.audio) return "-";
                    return Math.round(source.audio.volume * 100) + "%";
                }
                color: {
                    const source = Pipewire.defaultAudioSource;
                    if(!source || !source.audio || source.audio.muted) return root.theme.textMuted;
                    return root.theme.textPrimary;
                }
                font.pixelSize: theme.fontSize;
                font.family: theme.font;

                MouseArea {
                    anchors.fill: parent;
                    cursorShape: Qt.PointingHandCursor;
                    acceptedButtons: Qt.LeftButton;
                    onClicked: {
                        const source = Pipewire.defaultAudioSource;

                        if(source && source.audio) {
                            source.audio.muted ^= true;
                        }
                    }
                    onWheel: (wheel) => {
                        const source = Pipewire.defaultAudioSource;
                        if(!source || !source.audio) {
                            return;
                        }

                        let delta = wheel.angleDelta.y > 0 ? 0.01 : -0.01;
                        if(wheel.modifiers & Qt.ShiftModifier) {
                            delta *= 10;
                        }

                        source.audio.volume = Math.max(0, Math.min(1, source.audio.volume + delta));
                    }
                }
            }
        }
    }
}
