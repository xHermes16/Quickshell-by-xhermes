import QtQuick
import Quickshell

PanelWindow{
    id: barra

    property int alturaAncho: 32
    property int areaExclusiva: 20

    property string posicion: "Arriba"

    property bool clicableIzq: false
    property bool clicableCen: false
    property bool clicableDer: false

    property alias izquierda: seccionIzq.data
    property alias centro: seccionCen.data
    property alias derecha: seccionDer.data

    property alias hover: area.containsMouse

    //WlrLayershell.layer: WlrLayer.Overlay
    mask: Region{
        item: barra.clicableIzq ? seccionIzq : null
        Region{item: barra.clicableCen ? seccionCen : null}
        Region{item: barra.clicableDer ? seccionDer : null}
    }

    anchors{
        top: barra.posicion == "Arriba" || barra.posicion == "Derecha" || barra.posicion == "Izquierda" ? true : false
        left: barra.posicion == "Arriba" || barra.posicion == "Izquierda" || barra.posicion == "Abajo" ? true : false
        right: barra.posicion == "Arriba" || barra.posicion == "Derecha" || barra.posicion == "Abajo" ? true : false
        bottom: barra.posicion == "Abajo" || barra.posicion == "Derecha" || barra.posicion == "Izquierda" ? true : false
    }

    height: barra.posicion == "Arriba" || "Abajo" ? barra.alturaAncho : null 
    width: barra.posicion == "Derecha" || "Izquierda" ? barra.alturaAncho : null
    color: "transparent"
    exclusiveZone: barra.areaExclusiva

    MouseArea{
        id: area
        anchors.fill: parent
        hoverEnabled: true
        acceptedButtons: Qt.NoButton
    }

    Row{
        id: seccionIzq
        anchors.left: parent.left
        anchors.verticalCenter: parent.verticalCenter
        spacing: TemaPrincipal.rowSpacing
    }
    Row{
        id: seccionCen
        anchors.centerIn: parent
        spacing: TemaPrincipal.rowSpacing
    }
    Row{
        id: seccionDer
        anchors.right: parent.right
        anchors.verticalCenter: parent.verticalCenter
        spacing: TemaPrincipal.rowSpacing
    }
}