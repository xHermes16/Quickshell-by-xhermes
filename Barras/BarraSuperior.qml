import QtQuick

import "../Temas"
import "../Modulos"

EstiloBarra{
    areaExclusiva: 0
    clicableIzq: true
    clicableCen: true
    izquierda: [ModuloWorkspaces{}]
    centro: [ModuloHoraFecha{}]
    derecha: [ModuloBateria{}]
}