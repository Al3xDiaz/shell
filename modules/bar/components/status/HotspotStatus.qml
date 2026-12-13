import QtQuick
import Caelestia.Config
import qs.components
import qs.services

// Quick Wi-Fi hotspot control for the bar's status icons.
// Left click: turn the hotspot on. Right click: turn it off.
Item {
    id: root

    required property color colour

    implicitWidth: icon.implicitWidth
    implicitHeight: icon.implicitHeight

    StateLayer {
        // Make the click target a bit larger than the glyph
        anchors.fill: undefined
        anchors.centerIn: parent
        implicitWidth: icon.implicitWidth + Tokens.padding.small
        implicitHeight: icon.implicitHeight + Tokens.padding.small
        radius: Tokens.rounding.full

        acceptedButtons: Qt.LeftButton | Qt.RightButton
        onClicked: event => {
            if (event.button === Qt.RightButton)
                Hotspot.set(false);
            else
                Hotspot.set(true);
        }
    }

    MaterialIcon {
        id: icon

        anchors.centerIn: parent

        animate: true
        text: Hotspot.enabled ? "wifi_tethering" : "wifi_tethering_off"
        color: Hotspot.enabled ? Colours.palette.m3primary : root.colour
        opacity: Hotspot.busy ? 0.5 : 1
        fill: Hotspot.enabled ? 1 : 0
        fontStyle: Tokens.font.icon.size(Math.max(9, Math.round((Tokens.sizes.bar.innerWidth * 1.2) * 0.55))).build()
    }
}
