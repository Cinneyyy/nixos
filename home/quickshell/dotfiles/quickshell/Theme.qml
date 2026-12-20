import QtQuick

QtObject {
    required property string font;
    required property string iconFont;
    required property int fontSize;
    required property int iconFontSize;

    required property color bgBase;
    required property color bgSurface;
    required property color textPrimary;
    required property color textMuted;
    required property color accentPrimary;

    property color batteryGood: "#00ff00"
    property color batteryWarning: "#ffff00"
    property color batteryCritical: "#ff0000"
}
