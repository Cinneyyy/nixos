import QtQuick;
import QtQuick.Layouts;
import QtQuick.Controls;
import Quickshell;
import Quickshell.Io;
import Quickshell.Networking;
import Quickshell.Wayland;

PanelWindow {
    required property var theme;
    required property real statusHeight;
    required property int anchorIndex; // left, center, right
    required property int anchorMargin;
    readonly property var wifiDev: Networking.devices.values.find(dev => dev.type === DeviceType.Wifi);
    required property bool topAnchored;
    readonly property var wiredDev: Networking.devices.values.find(dev => dev.type === DeviceType.Wired);
    readonly property int numWifiNetworks: wifiDev?.networks?.values?.length ?? 0;
    readonly property bool hasWiredLink: (wiredDev === null || wiredDev === undefined) ? false : wiredDev.hasLink;
    readonly property bool anyConnectionAtAll: numWifiNetworks > 0 || hasWiredLink;
    property int keyboardClients: 0;

    id: networkMenu;
    color: "transparent";
    implicitWidth: 240;
    implicitHeight: anyConnectionAtAll ? columnLayout.implicitHeight+24 : 50;
    anchors.top: topAnchored;
    anchors.bottom: !topAnchored;
    margins.top: topAnchored ? statusHeight + 14 : 0;
    margins.bottom: !topAnchored ? statusHeight + 14 : 0;
    anchors.left: anchorIndex === 0;
    anchors.right: anchorIndex === 2;
    margins.left: anchorIndex === 0 ? anchorMargin / Quickshell.env("QT_SCALE_FACTOR") + 14 : 0;
    margins.right: anchorIndex === 2 ? anchorMargin / Quickshell.env("QT_SCALE_FACTOR") + 14 : 0;
    exclusionMode: ExclusionMode.Ignore;
    WlrLayershell.keyboardFocus: keyboardClients > 0 ? WlrKeyboardFocus.OnDemand : WlrKeyboardFocus.None;

    function setActive(active) {
        networkMenu.visible = active;
        NetworkVpnService.updateTimerRunning = visible;

        if(wifiDev) {
            wifiDev.scannerEnabled = visible;
        }
    }

    function toggle() {
        setActive(!networkMenu.visible);
    }

    IpcHandler {
        target: "networkMenu";

        function toggle(): void {
            networkMenu.toggle();
        }

        function set(visible: bool): void {
            networkMenu.setActive(visible);
        }

        function get(): bool {
            return networkMenu.visible;
        }

        function getMargin(): int {
            return anchorMargin;
        }

        function setMargin(margin: int): void {
            networkMenu.anchorMargin = margin;
        }

        function getAnchorIndex(): int {
            return networkMenu.anchorIndex;
        }

        function setAnchorIndex(index: int): void {
            networkMenu.anchorIndex = index;
        }
    }

    Rectangle {
        anchors.fill: parent;
        color: theme.bgBase;
        radius: 12;
        border.color: theme.bgSurface;
        border.width: 2;

        ColumnLayout {
            id: columnLayout;
            anchors.left: parent.left;
            anchors.right: parent.right;
            anchors.top: parent.top;
            anchors.margins: 12;
            spacing: 14;

            Text {
                visible: !anyConnectionAtAll;
                text: "No networks found :'(";
                font.family: theme.font;
                font.pixelSize: theme.fontSize;
                color: theme.textMuted;
                Layout.alignment: Qt.AlignCenter;
            }

            NetworkEntry {
                nw: NetworkVpnService.virtNetworkInterface;
                visible: anyConnectionAtAll;
                theme: root.theme;
                entryWidth: networkMenu.width - 16;
                window: networkMenu;
            }

            Rectangle {
                color: root.theme.bgSurface;
                implicitHeight: 2;
                visible: anyConnectionAtAll;
                Layout.fillWidth: true;
                Layout.leftMargin: -10;
                Layout.rightMargin: -10;
                Layout.topMargin: -4;
                Layout.bottomMargin: -4;
            }

            NetworkEntry {
                visible: hasWiredLink;
                nw: hasWiredLink ? wiredDev.network : null;
                theme: root.theme;
                entryWidth: networkMenu.width - 16;
                nameOverride: "Ethernet";
                window: networkMenu;
            }

            Rectangle {
                visible: hasWiredLink && numWifiNetworks > 0;
                color: root.theme.bgSurface;
                implicitHeight: 2;
                Layout.fillWidth: true;
                Layout.leftMargin: -10;
                Layout.rightMargin: -10;
                Layout.topMargin: -4;
                Layout.bottomMargin: -4;
            }

            Repeater {
                id: wifiEntries;
                model: wifiDev?.networks;

                delegate: NetworkEntry {
                    required property WifiNetwork modelData;
                    nw: modelData;
                    theme: root.theme;
                    entryWidth: networkMenu.width - 16;
                    window: networkMenu;
                    shareMenu: shareMenuWindow;
                }
            }
        }
    }

    NetworkShareMenu {
        id: shareMenuWindow;
        visible: false;
        theme: networkMenu.theme;
    }
}
