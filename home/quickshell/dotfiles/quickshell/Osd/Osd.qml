import Quickshell
import Quickshell.Io
import Quickshell.Wayland
import Quickshell.Services.Pipewire
import QtQuick
import QtQuick.Layouts

Scope {
    required property var theme;

    property int stayTime: 2000;

    property bool inVisible: false;
    property real inVolume: 0;
    property bool inMuted: false;
    property bool inInit: false;

    property bool outVisible: false;
    property real outVolume: 0;
    property bool outMuted: false;
    property bool outInit;

    id: root;

    PwObjectTracker {
        objects: [Pipewire.defaultAudioSink, Pipewire.defaultAudioSource];
    }

    Connections {
        target: Pipewire.defaultAudioSink?.audio ?? null;

        function onVolumeChanged() {
            root.outVolume = Pipewire.defaultAudioSink.audio.volume;

            if(outInit) {
                root.outVisible = true;
                outVolumeHideTimer.restart();
            }

            outInit = true;
        }

        function onMutedChanged() {
            root.outMuted = Pipewire.defaultAudioSink.audio.muted;
            root.outVisible = true;
            outVolumeHideTimer.restart();
        }
    }

    Connections {
        target: Pipewire.defaultAudioSource?.audio ?? null;

        function onVolumeChanged() {
            root.inVolume = Pipewire.defaultAudioSource.audio.volume;

            if(inInit) {
                root.inVisible = true;
                inVolumeHideTimer.restart();
            }

            inInit = true;
        }

        function onMutedChanged() {
            root.inMuted = Pipewire.defaultAudioSource.audio.muted;
            root.inVisible = true;
            inVolumeHideTimer.restart();
        }
    }

    Timer {
        id: outVolumeHideTimer;
        interval: stayTime;
        onTriggered: root.outVisible = false;
    }

    Timer {
        id: inVolumeHideTimer;
        interval: stayTime;
        onTriggered: root.inVisible = false;
    }

    Variants {
        model: Quickshell.screens;

        PanelWindow {
            required property var modelData;
            screen: modelData;

            visible: root.inVisible || root.outVisible;
            focusable: false;
            color: "transparent";

            WlrLayershell.layer: WlrLayer.Overlay;
            WlrLayershell.keyboardFocus: WlrKeyboardFocus.None;

            WlrLayershell.namespace: "quickshell-osd";
            exclusionMode: ExclusionMode.Ignore;
            mask: Region {}

            anchors {
                top: true;
                bottom: true;
            }

            implicitWidth: 250;

            Column {
                anchors.centerIn: parent;
                spacing: 12;
                topPadding: 500;

                SliderValueDisplay {
                    value: root.outVolume;
                    muted: root.outMuted;
                    theme: root.theme;
                    show: root.outVisible;
                    icon: {
                        if(muted || value <= 0) return "󰖁";
                        else return "󰕾";

                        // if(muted || value <= 0) return "󰖁";
                        // else if(value < 0.2) return "󰕿";
                        // else if(value < 0.50) return "󰖀";
                        // else return "󰕾";
                    }
                }

                SliderValueDisplay {
                    value: root.inVolume;
                    muted: root.inMuted;
                    theme: root.theme;
                    show: root.inVisible;
                    icon: {
                        if(muted || value <= 0) return "󰍭";
                        else return "󰍬";
                    }
                }
            }
        }
    }
}
