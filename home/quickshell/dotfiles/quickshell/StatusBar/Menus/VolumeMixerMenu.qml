import QtQuick;
import QtQuick.Layouts;
import QtQuick.Controls;
import Quickshell;
import Quickshell.Io;
import Quickshell.Services.Pipewire;

PanelWindow {
    required property var theme;
    required property real statusHeight;
    required property int anchorIndex; // left, center, right
    required property int anchorMargin;
    required property bool topAnchored;
    property int windowWidth: 300; // Here as an extra property to emphasize that this can be changed (I'm no UI designer -- I worked hard for this to work dynamically, okay?)
    
    id: volMixer;
    color: "transparent";
    implicitWidth: windowWidth;
    implicitHeight: speakerEntry.height + (clientEntries.count === 0 ? 17 : 31 + (speakerEntry.height + 6) * clientEntries.count);
    anchors.top: topAnchored;
    anchors.bottom: !topAnchored;
    margins.top: topAnchored ? statusHeight + 14 : 0;
    margins.bottom: !topAnchored ? statusHeight + 14 : 0;
    anchors.left: anchorIndex === 0;
    anchors.right: anchorIndex === 2;
    margins.left: anchorIndex === 0 ? anchorMargin / Quickshell.env("QT_SCALE_FACTOR") + 14 : 0;
    margins.right: anchorIndex === 2 ? anchorMargin / Quickshell.env("QT_SCALE_FACTOR") + 14 : 0;
    exclusionMode: ExclusionMode.Ignore;

    IpcHandler {
        target: "volumeMixer";

        function toggle(): void {
            volMixer.visible ^= true;
        }

        function set(visible: bool): void {
            volMixer.visible = visible;
        }

        function get(): bool {
            return volMixer.visible;
        }

        function getWidth(): int {
            return volMixer.windowWidth;
        }

        function setWidth(newWidth: int) {
            volMixer.windowWidth = newWidth;
        }

        function getMargin(): int {
            return volMixer.anchorMargin;
        }

        function setMargin(margin: int): void {
            volMixer.anchorMargin = margin;
        }

        function getAnchorIndex(): int {
            return volMixer.anchorIndex;
        }

        function setAnchorIndex(index: int): void {
            volMixer.anchorIndex = index;
        }
    }

    Rectangle {
        anchors.fill: parent;
        color: theme.bgBase;
        radius: 12;
        border.color: theme.bgSurface;
        border.width: 2;

        ScrollView {
            anchors.fill: parent;
            contentWidth: availableWidth;

            ColumnLayout {
                anchors.fill: parent;
                anchors.margins: 8 + 4;
                spacing: 8 + 6;

                PwNodeLinkTracker {
                    id: linkTracker;
                    node: Pipewire.defaultAudioSink;
                }

                VolumeMixerEntry { 
                    id: speakerEntry;
                    node: Pipewire.defaultAudioSink;
                    nameOverride: "Speaker";
                    theme: root.theme;
                    entryWidth: volMixer.width - 16;
                }

                Rectangle {
                    color: root.theme.bgSurface;
                    implicitHeight: 2;
                    Layout.fillWidth: true;
                    Layout.leftMargin: -10;
                    Layout.rightMargin: -10;
                    Layout.topMargin: -4;
                    Layout.bottomMargin: -4;
                    visible: clientEntries.count > 0;
                }

                Repeater {
                    id: clientEntries;
                    model: linkTracker.linkGroups;

                    VolumeMixerEntry {
                        required property PwLinkGroup modelData;
                        node: modelData.source;
                        theme: root.theme;
                        entryWidth: volMixer.width - 16;
                    }
                }
            }
        }
    }
}
