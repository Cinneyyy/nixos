import QtQuick;
import Quickshell.Hyprland;
// import "../WindowNameFormatter.js" as NameFormatter;
import "..";

Rectangle {
    height: 24;
    width: titleText.width + 16;
    radius: 12;
    color: root.theme.bgSurface;

    Text {
        id: titleText;
        text: {
            const window = Hyprland.activeToplevel;
            if(!window || !window.wayland?.appId) {
                return "desktop";
            }

            WindowNameFormatter.format(window.wayland.appId);
            return WindowNameFormatter.formattedAppName;
        }
        color: root.theme.textPrimary;
        font.pixelSize: theme.fontSize;
        font.family: theme.font;
        elide: Text.ElideRight;
        anchors.centerIn: parent;
    }
}
