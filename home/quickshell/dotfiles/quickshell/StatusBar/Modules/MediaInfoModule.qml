import Quickshell;
import QtQuick;
import Quickshell.Services.Mpris;

Rectangle {
    property color iconColor: root.theme.accentPrimary;

    height: 24;
    width: nowPlayingContent.width + 16;
    radius: 12;
    color: root.theme.bgSurface;
    visible: activePlayer !== null;

    property var activePlayer: {
        const players = Mpris.players.values;
        if(!players || players.length === 0) return null;
        for(const p of players) {
            if(p.playbackState === MprisPlaybackState.Playing) return p;
        }
        return players[0];
    }

    Row {
        id: nowPlayingContent;
        anchors.verticalCenter: parent.verticalCenter;
        anchors.left: parent.left;
        anchors.leftMargin: 8;
        spacing: 6;

        Text {
            anchors.verticalCenter: parent.verticalCenter;
            text: activePlayer && activePlayer.isPlaying ? "󰏤" : "󰐊";
            color: iconColor;
            font.pixelSize: theme.iconFontSize;
            font.family: theme.iconFont;
        }

        Text {
            anchors.verticalCenter: parent.verticalCenter;
            text: activePlayer ? activePlayer.trackTitle ?? "" : "";
            color: root.theme.textPrimary;
            font.pixelSize: theme.fontSize;
            font.family: theme.font;
            elide: Text.ElideRight;
            width: Math.min(implicitWidth, 400);
        }
    }

    MouseArea {
        anchors.fill: parent;
        cursorShape: Qt.PointingHandCursor;
        acceptedButtons: Qt.LeftButton | Qt.MiddleButton | Qt.RightButton;
        onClicked: mouse => {
            if(mouse.button === Qt.LeftButton) {
                activePlayer.togglePlaying();
            }
            else if(mouse.button === Qt.MiddleButton) {
                if(activePlayer.canQuit) {
                    activePlayer.quit();
                }
                else {
                    activePlayer.stop();
                }
            }
            else if(mouse.button === Qt.RightButton) {
                if(activePlayer.canRaise) {
                    activePlayer.raise();
                }
            }
        }
        onDoubleClicked: mouse => {
            if(mouse.button === Qt.LeftButton) {
                if(activePlayer.canGoNext) {
                    activePlayer.next();
                }
            }
            else if(mouse.button === Qt.RightButton) {
                if(activePlayer.canGoPrevious) {
                    activePlayer.previous();
                }
            }
        }
    }
}
