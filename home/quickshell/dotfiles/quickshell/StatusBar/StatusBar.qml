import Quickshell
import QtQuick
import Quickshell.Io
import Quickshell.Services.Pipewire
import Quickshell.Hyprland
import "Modules"
import "Modules/SystemResources"
import "Menus"

Scope {
    required property var theme;
    property bool atBottom: false;
    property bool visible: true;
    property int height: 36;

    id: root;

    IpcHandler {
        target: "statusBar";

        function toggle(): void {
            root.visible ^= true;
        }

        function set(visible: bool): void {
            root.visible = visible;
        }

        function get(): bool {
            return root.visible;
        }

        function setHeight(newHeight: int): void {
            root.height = newHeight;
        }

        function getHeight(): int {
            return root.height;
        }

        function setAtBottom(atBottom: bool): void {
            root.atBottom = atBottom;
        }

        function getAtBottom(): bool {
            return root.atBottom;
        }
    }

    Variants {
        model: Quickshell.screens;

        PanelWindow {
            required property var modelData;

            screen: modelData;
            visible: root.visible;
            id: statusBarWindow;

            anchors {
                top: root.atBottom ? false : true;
                bottom: root.atBottom ? true : false;
                left: true;
                right: true;
            }

            implicitHeight: root.height;
            color: root.theme.bgBase;

            // Volume scroll
            MouseArea {
                anchors.fill: parent;
                acceptedButtons: Qt.MiddleButton;
                onClicked: mouse => {
                    const dev = (mouse.modifiers & Qt.MetaModifier)
                        ? Pipewire.defaultAudioSource
                        : Pipewire.defaultAudioSink;

                    if(dev && dev.audio)
                        dev.audio.muted ^= true;
                }
                onWheel: (wheel) => {
                    const dev = (wheel.modifiers & Qt.MetaModifier)
                        ? Pipewire.defaultAudioSource
                        : Pipewire.defaultAudioSink;

                    if(!dev || !dev.audio)
                        return;

                    let delta = wheel.angleDelta.y > 0 ? 0.01 : -0.01;
                    if(wheel.modifiers & Qt.ShiftModifier) {
                        delta *= 10;
                    }

                    dev.audio.volume = Math.max(0, Math.min(1, dev.audio.volume + delta));
                }
            }

            Item {
                anchors.fill: parent;
                anchors.leftMargin: 10;
                anchors.rightMargin: 10;

                // Left section
                Row {
                    id: leftSection;
                    anchors.left: parent.left;
                    anchors.verticalCenter: parent.verticalCenter;
                    spacing: 8;

                    // Modules
                    BatterySrModule { } // Only visible if a battery is detected.
                    CpuMemorySrModule {
                    }
                    NetSpeedSrModule {
                        includeNetStatus: true;
                        showDownload: true;
                        showUpload: false;
                        minUnit: 1;
                        networkMenu: networkMenu;
                    }
                    // NetStatusSrModule {
                    //     networkMenu: networkMenu;
                    // }
                }

                // Center section
                Row {
                    id: centerSection;
                    anchors.verticalCenter: parent.verticalCenter;
                    anchors.horizontalCenter: parent.horizontalCenter;
                    spacing: 8;

                    // Modules
                    TimeModule { }
                    // MediaInfoModule { }
                }

                // Right section
                Row {
                    id: rightSection;
                    anchors.right: parent.right;
                    anchors.verticalCenter: parent.verticalCenter;
                    spacing: 8;

                    // Modules
                    FocusedWindowModule { }
                    // CaffeineModule {
                    //     window: statusBarWindow;
                    // }
                    ThemeModule { }
                    // TogglesModule {
                    //     dndVisible: false;
                    //     caffeineVisible: true;
                    //     themeVisible: true;
                    //
                    //     dndActive: false;
                    //     caffeineActive: false;
                    //
                    //     window: statusBarWindow;
                    // }
                    BrightnessModule { } // Hidden if not supported.
                    VolumeModule {
                        volumeMixer: volMixer;
                    }
                    WorkspacesModule {
                        screen: statusBarWindow.screen;
                    }
                    // SystemTrayModule { }
                    PowerModule {
                        powerMenu: powerMenu;
                    }
                }
            }

            // Menus
            Scope {
                VolumeMixerMenu {
                    visible: false;
                    id: volMixer;
                    theme: root.theme;
                    statusHeight: root.height;
                    anchorIndex: 2;
                    anchorMargin: 180; // Sadly has to be adjusted manually atm, until I figure out how the fuck I bind this to the corresponding module.
                    topAnchored: !root.atBottom;
                }

                PowerMenu {
                    visible: false;
                    id: powerMenu;
                    theme: root.theme;
                    statusHeight: root.height;
                    anchorIndex: 2;
                    anchorMargin: 0;
                    topAnchored: !root.atBottom;
                }

                NetworkMenu {
                    visible: false;
                    id: networkMenu;
                    theme: root.theme;
                    statusHeight: root.height;
                    anchorIndex: 0;
                    anchorMargin: 330;
                    topAnchored: !root.atBottom;
                }
            }
        }
    }
}
