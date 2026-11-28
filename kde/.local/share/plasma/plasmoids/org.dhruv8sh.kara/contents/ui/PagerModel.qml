import QtQuick
import org.kde.taskmanager as TaskManager
import org.kde.plasma.plasma5support as P5Support

Item {
    id: root
    visible: false

    property int currentPage: 0
    readonly property int count: vdi.numberOfDesktops
    readonly property int rowCount: Math.max(1, vdi.desktopLayoutRows)

    function syncPage() {
        const i = vdi.desktopIds.indexOf(vdi.currentDesktop)
        currentPage = i < 0 ? 0 : i
    }

    function qdbus(args) {
        exec.connectSource("qdbus6 org.kde.KWin /VirtualDesktopManager " + args)
    }

    function changePage(i) {
        if (i >= 0 && i < vdi.desktopIds.length)
            qdbus("org.freedesktop.DBus.Properties.Set org.kde.KWin.VirtualDesktopManager current '" + vdi.desktopIds[i] + "'")
    }
    function addDesktop() {
        qdbus("org.kde.KWin.VirtualDesktopManager.createDesktop " + vdi.numberOfDesktops + " 'Desktop " + (vdi.numberOfDesktops + 1) + "'")
    }
    function removeDesktop() {
        qdbus("org.kde.KWin.VirtualDesktopManager.removeDesktop '" + vdi.desktopIds[vdi.desktopIds.length - 1] + "'")
    }

    TaskManager.VirtualDesktopInfo { id: vdi }

    P5Support.DataSource {
        id: exec
        engine: "executable"
        connectedSources: []
        onNewData: (source, data) => disconnectSource(source)
    }

    Connections {
        target: vdi
        function onCurrentDesktopChanged() { root.syncPage() }
        function onDesktopIdsChanged()     { root.syncPage() }
    }
    Component.onCompleted: syncPage()
}
