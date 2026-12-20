import QtQuick;
import Quickshell;

Rectangle {
    required property var window;
    property color iconColor: root.theme.accentPrimary;
    property bool dndActive: false;
    property bool caffeineActive: false;
    required property bool dndVisible;
    required property bool caffeineVisible;
    required property bool themeVisible;

    height: 24;
    width: togglesContent.width;
    radius: 12;
    color: root.theme.bgSurface;

    Row {
        id: togglesContent;
        spacing: -6;

        DoNotDisturbModule {
            visible: dndVisible;
            active: dndActive && dndVisible;
            background: false;
        }

        Seperator {
            visible: dndVisible && (caffeineVisible || themeVisible);
        }

        CaffeineModule {
            visible: caffeineVisible;
            active: caffeineActive && caffeineVisible;
            background: false;
            window: window;
        }

        Seperator {
            visible: caffeineVisible && themeVisible;
        }

        ThemeModule {
            active: themeVisible;
            background: false
        }
    }
}
