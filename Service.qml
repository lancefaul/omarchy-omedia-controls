import QtQuick

// The shell builds BarWidget.qml once per bar (a bar per monitor), and two
// enabled IpcHandlers for one target make Quickshell log "another handler is
// registered" and ignore the second. This service has one job: keep the list
// of widgets so only the first answers `omarchy-shell lancefaul.omedia-controls`.
// A widget joins when it has the service and leaves when destroyed; the next
// one then owns the target (Quickshell also promotes a refused handler once
// the registered one goes, so the order of the two `enabled` updates at a
// hand-over doesn't matter). It holds no media state.
QtObject {
  property var ipcWidgets: []
  readonly property var ipcOwner: ipcWidgets.filter(function (w) { return !!w })[0] || null
  function joinIpc(widget) {
    if (widget && ipcWidgets.indexOf(widget) < 0) ipcWidgets = ipcWidgets.concat([widget])
  }
  function leaveIpc(widget) {
    // Anything already gone reads null: dropped here too.
    ipcWidgets = ipcWidgets.filter(function (w) { return w && w !== widget })
  }
}
