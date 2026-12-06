import QtQuick

Item {
    id: view

    implicitWidth: panel.implicitWidth
    implicitHeight: panel.implicitHeight

    signal closeRequested

    Displays { id: displays }

    Panel {
        id: panel

        width: view.implicitWidth
        height: view.implicitHeight
        displays: displays
        active: true

        onCloseRequested: view.closeRequested()
    }
}
