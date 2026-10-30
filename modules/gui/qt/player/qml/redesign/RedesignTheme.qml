// SPDX-License-Identifier: GPL-2.0-or-later
import QtQuick

// Oat (light) and Sumi (dark), the palettes of the Nagi themes.
QtObject {
    property real scaleFactor: 1
    // Callers still pass this through; each theme has its own atomic orange.
    property color accentColor: "#f0702b"
    property bool lightTheme: false
    // Standalone previews use the design default; the app supplies a live preference.
    readonly property bool transparencyEnabled: typeof redesignAppearance === "undefined" || !redesignAppearance
        ? true : redesignAppearance.backdropBlurEnabled
    readonly property bool compactMenus: typeof redesignAppearance !== "undefined" && !!redesignAppearance
        && redesignAppearance.compactMenus === true
    readonly property real menuItemHeight: dp(compactMenus ? 28 : 48)
    readonly property real menuItemPadding: dp(compactMenus ? 8 : 14)
    readonly property real menuPadding: dp(compactMenus ? 2 : 4)
    readonly property real floatingOpacity: transparencyEnabled ? 0.90 : 1
    readonly property color background: lightTheme ? "#e1dfd1" : "#1c1b18"
    readonly property color panel: lightTheme ? "#ebebdf" : "#141412"
    readonly property color floatingPanel: lightTheme ? Qt.rgba(244 / 255, 243 / 255, 236 / 255, floatingOpacity) : Qt.rgba(20 / 255, 20 / 255, 18 / 255, floatingOpacity)
    readonly property color libraryPanel: panel
    readonly property color libraryOverlay: floatingPanel
    readonly property color libraryNavigation: lightTheme ? background : "#1c1b18"
    readonly property color libraryNavigationOverlay: lightTheme ? Qt.rgba(225 / 255, 223 / 255, 209 / 255, transparencyEnabled ? 0.75 : 1) : "#1c1b18"
    readonly property color field: lightTheme ? "#f4f3ec" : "#100f0e"
    readonly property color border: lightTheme ? "#c9c7b9" : "#2e2d29"
    readonly property color foreground: lightTheme ? "#4a4942" : "#9c9a8e"
    readonly property color bright: lightTheme ? "#1a1a17" : "#ebebdf"
    readonly property color settingsHeading: lightTheme ? bright : "#bdbbae"
    readonly property color playerHeading: lightTheme ? bright : "#a09e91"
    readonly property color playerLabel: lightTheme ? foreground : "#807e73"
    readonly property color hover: lightTheme ? "#d6d4c5" : "#262521"
    readonly property color selected: lightTheme ? "#cbc9ba" : "#34332e"
    readonly property color accent: lightTheme ? "#e9631a" : "#f0702b"
    readonly property color menuAccent: Qt.darker(accent, 1.23)
    readonly property real accentFillOpacity: lightTheme ? 0.30 : 0.24
    readonly property color progress: tintAccent(field, accentFillOpacity)
    readonly property color sliderTick: lightTheme ? Qt.darker(field, 1.12) : tintAccent(field, 0.1)
    readonly property color subtitleCue: lightTheme ? "#cbc9ba" : "#22211d"
    readonly property color subtitleCueText: lightTheme ? "#1a1a17" : bright
    readonly property color subtitleCueProgress: tintAccent(subtitleCue, accentFillOpacity)
    readonly property color danger: "#d33718"
    readonly property color dangerBackground: lightTheme ? "#f6e0d4" : "#1f1410"

    function dp(value: real): real { return value * scaleFactor }
    function tintAccent(background: color, opacity: real): color {
        return Qt.tint(background, Qt.rgba(accent.r, accent.g, accent.b, opacity))
    }
}
