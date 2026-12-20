import QtQuick;
import Quickshell;

Rectangle {
    required property var window;
    property color iconColor: root.theme.accentPrimary;
    property bool dndActive: false;
    property bool caffeineActive: false;

    height: 24;
    width: togglesContent.width;
    radius: 12;
    color: root.theme.bgSurface;

    Row {
        id: togglesContent;
        spacing: -6;

        DoNotDisturbModule {
            active: dndActive;
            background: false;
        }

        Seperator { }

        CaffeineModule {
            active: caffeineActive;
            background: false;
            window: window;
        }
    }
}
