import Quickshell
import Quickshell.Wayland
import Quickshell.Widgets
import Quickshell.Io
import Quickshell.Services.Notifications
import QtQuick
import QtQuick.Layouts

Scope {
    required property var theme;

    id: root;

    IpcHandler {
        target: "notifications"

        function dismissAll(): void {
            NotificationService.dismissAll();
        }

        function dndSet(active: bool): void {
            NotificationService.doNotDisturb = active;
        }

        function dndGet(): bool {
            return NotificationService.doNotDisturb;
        }

        function dndToggle(): void {
            NotificationService.doNotDisturb ^= true;
        }
    }

    Variants {
        model: Quickshell.screens;

        PanelWindow {
            id: notifWindow;
            required property var modelData;
            screen: modelData;

            visible: NotificationService.notifications.length > 0;
            focusable: false;
            color: "transparent";

            WlrLayershell.layer: WlrLayer.Overlay;
            WlrLayershell.keyboardFocus: WlrKeyboardFocus.None;
            WlrLayershell.namespace: "quickshell-notifications";

            exclusionMode: ExclusionMode.Ignore;

            anchors {
                top: true;
                right: true;
            }

            margins.top: 56;

            implicitWidth: 360 + 20;
            implicitHeight: notifColumn.implicitHeight + 56 + 10;

            ColumnLayout {
                id: notifColumn;
                anchors.top: parent.top;
                anchors.right: parent.right;
                anchors.rightMargin: 20;
                width: 360;
                spacing: 8;

                Repeater {
                    model: ScriptModel {
                        values: NotificationService.notifications;
                        objectProp: "seqId";
                    }

                    Rectangle {
                        id: notifCard;
                        required property var modelData;
                        required property int index;

                        Layout.fillWidth: true;
                        Layout.preferredHeight: cardContent.implicitHeight + 24;
                        radius: 12;
                        color: root.theme.bgBase;
                        clip: true;
                        border.color: theme.bgSurface;
                        border.width: 2;

                        HoverHandler {
                            id: cardHover;
                            onHoveredChanged: {
                                // TODO: fix animation only changing on one screen.
                                if(hovered) {
                                    notifCard.modelData.timer.restart();
                                    notifCard.modelData.timer.stop();
                                    timeoutAnim.stop();
                                    progressBar.width = progressBar.parent.width;
                                }
                                else {
                                    notifCard.modelData.expireTimeout = notifCard.modelData.defaultTimeout;
                                    notifCard.modelData.timer.restart();
                                    timeoutAnim.restart();
                                }
                            }
                        }

                        TapHandler {
                            enabled: notifCard.modelData.actions.length === 1;
                            acceptedButtons: Qt.LeftButton | Qt.RightButton;
                            onTapped: (_, button) => {
                                if(button === Qt.LeftButton) {
                                    notifCard.modelData.invokeAction(notifCard.modelData.actions[0].identifier);
                                }
                                else if(button === Qt.RightButton) {
                                    notifCard.modelData.dismiss();
                                }
                            }
                        }

                        NumberAnimation on opacity {
                            id: entryAnim
                            from: 0; to: 1
                            duration: 200
                            easing.type: Easing.OutCubic
                            running: false
                        }
                        Component.onCompleted: entryAnim.start()

                        ColumnLayout {
                            id: cardContent
                            anchors.fill: parent
                            anchors.leftMargin: 12
                            anchors.rightMargin: 12
                            anchors.topMargin: 12
                            anchors.bottomMargin: 12
                            spacing: 6

                            RowLayout {
                                Layout.fillWidth: true
                                spacing: 8

                                Item {
                                    Layout.preferredWidth: 16
                                    Layout.preferredHeight: 16
                                    Layout.alignment: Qt.AlignVCenter

                                    IconImage {
                                        anchors.centerIn: parent
                                        source: Quickshell.iconPath(notifCard.modelData.appIcon, true)
                                        implicitSize: 16
                                        visible: notifCard.modelData.appIcon !== ""
                                    }

                                    Text {
                                        anchors.centerIn: parent
                                        visible: notifCard.modelData.appIcon === ""
                                        text: {
                                            const name = notifCard.modelData.appName.toLowerCase();
                                            if(name.includes("discord")) return "󰙯";
                                            if(name.includes("firefox")) return "󰈹";
                                            if(name.includes("whatsapp")) return "󰖣";
                                            if(name.includes("steam")) return "󰓓";
                                            if(name.includes("signal")) return "󰘊"; // There is no signal messenger icon, okay?
                                            return "󰂚";
                                        }
                                        color: root.theme.accentPrimary
                                        font.pixelSize: root.theme.iconFontSize
                                        font.family: root.theme.font
                                    }
                                }

                                Text {
                                    text: notifCard.modelData.appName || "Notification"
                                    color: root.theme.textPrimary;
                                    font.pixelSize: root.theme.fontSize
                                    font.family: root.theme.font
                                    Layout.alignment: Qt.AlignVCenter
                                }

                                Item { Layout.fillWidth: true }
                            }

                            Text {
                                text: notifCard.modelData.summary
                                color: root.theme.textPrimary
                                font.pixelSize: 13
                                font.family: root.theme.font
                                font.bold: true
                                elide: Text.ElideRight
                                Layout.fillWidth: true
                                visible: text !== ""
                            }

                            RowLayout {
                                Layout.fillWidth: true
                                spacing: 8
                                visible: notifCard.modelData.body !== "" || notifCard.modelData.image !== ""

                                Text {
                                    text: notifCard.modelData.body
                                    color: root.theme.textPrimary
                                    font.pixelSize: 12
                                    font.family: root.theme.font
                                    wrapMode: Text.Wrap
                                    maximumLineCount: 3
                                    elide: Text.ElideRight
                                    Layout.fillWidth: true
                                    visible: text !== ""
                                    textFormat: Text.PlainText
                                }

                                Rectangle {
                                    Layout.preferredWidth: 24
                                    Layout.preferredHeight: 24
                                    radius: 4
                                    color: "transparent"
                                    clip: true
                                    visible: notifCard.modelData.image !== ""

                                    Image {
                                        anchors.fill: parent
                                        source: notifCard.modelData.image
                                        fillMode: Image.PreserveAspectCrop
                                        sourceSize.width: 24
                                        sourceSize.height: 24
                                    }
                                }
                            }

                            RowLayout {
                                Layout.fillWidth: true
                                spacing: 6
                                visible: notifCard.modelData.actions.length > 1;

                                Repeater {
                                    model: notifCard.modelData.actions

                                    Rectangle {
                                        id: actionBtn
                                        required property var modelData

                                        Layout.preferredHeight: 26
                                        Layout.preferredWidth: actionText.width + 16
                                        radius: 6
                                        color: actionHover.containsMouse ? root.theme.bgSurface : root.theme.bgSurface

                                        Behavior on color {
                                            ColorAnimation { duration: 100 }
                                        }

                                        Text {
                                            id: actionText
                                            anchors.centerIn: parent
                                            text: actionBtn.modelData.text || ""
                                            color: root.theme.textPrimary
                                            font.pixelSize: root.theme.fontSize
                                            font.family: root.theme.font
                                        }

                                        MouseArea {
                                            id: actionHover
                                            anchors.fill: parent
                                            hoverEnabled: true
                                            cursorShape: Qt.PointingHandCursor
                                            onClicked: notifCard.modelData.invokeAction(actionBtn.modelData.identifier)
                                        }
                                    }
                                }
                            }

                            Rectangle {
                                Layout.fillWidth: true
                                height: 2
                                radius: 1
                                color: root.theme.bgSurface
                                Layout.topMargin: 2

                                Rectangle {
                                    id: progressBar
                                    height: parent.height
                                    width: parent.width
                                    radius: 1
                                    color: root.theme.accentPrimary
                                    opacity: 0.6

                                    SequentialAnimation {
                                        id: timeoutAnim
                                        running: true
                                        PauseAnimation { duration: 50 }
                                        NumberAnimation {
                                            target: progressBar
                                            property: "width"
                                            to: 0
                                            duration: notifCard.modelData.expireTimeout > 0
                                                ? notifCard.modelData.expireTimeout
                                                : notifCard.modelData.defaultTimeout
                                        }
                                    }
                                }
                            }

                        }

                        MouseArea {
                            anchors.fill: parent;
                            anchors.topMargin: 30;
                            z: -1;
                            onClicked: notifCard.modelData.dismiss();
                            cursorShape: Qt.PointingHandCursor;
                        }
                    }
                }
            }
        }
    }
}
