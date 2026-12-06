import QtQuick
import Quickshell
import Quickshell.Wayland

// O painel de Lura Monitor numa janela flutuante. Fecha com Esc, clique fora ou o
// botão de fechar do próprio painel.
Scope {
    Variants {
        model: Quickshell.screens.length > 0 ? [Quickshell.screens[0]] : []

        PanelWindow {
            required property var modelData

            screen: modelData

            anchors {
                left: true
                right: true
                top: true
                bottom: true
            }

            exclusionMode: ExclusionMode.Ignore
            WlrLayershell.namespace: "monman"
            WlrLayershell.layer: WlrLayer.Overlay
            focusable: true
            color: "transparent"

            // clicar fora do painel fecha
            MouseArea {
                anchors.fill: parent
                onClicked: Qt.quit()
            }

            Loader {
                anchors.centerIn: parent

                source: "modules/Brightness/View.qml"
                onLoaded: item.closeRequested.connect(Qt.quit)
            }
        }
    }
}
