pragma Singleton
import QtQuick
import Quickshell
import Quickshell.Io

// Workspace/window state from `niri msg --json event-stream`.
Singleton {
    id: root

    property var workspaces: []   // sorted by idx
    property var windows: ({})    // window id -> window object
    property var occupied: ({})   // workspace id -> window count
    property string focusedTitle: ""
    property string focusedAppId: ""

    function focusWorkspace(ws) {
        Quickshell.execDetached(["niri", "msg", "action", "focus-workspace", String(ws.idx)]);
    }

    function focusRelative(down) {
        Quickshell.execDetached(["niri", "msg", "action", down ? "focus-workspace-down" : "focus-workspace-up"]);
    }

    function setWorkspaces(list) {
        workspaces = list.slice().sort((a, b) => a.idx - b.idx);
    }

    function setWindows(map) {
        windows = map;
        const occ = {};
        let focused = null;
        for (const id in map) {
            const w = map[id];
            if (w.workspace_id !== null && w.workspace_id !== undefined)
                occ[w.workspace_id] = (occ[w.workspace_id] || 0) + 1;
            if (w.is_focused) focused = w;
        }
        occupied = occ;
        focusedTitle = focused ? (focused.title || focused.app_id || "") : "";
        focusedAppId = focused ? (focused.app_id || "") : "";
    }

    function handle(line) {
        let ev;
        try { ev = JSON.parse(line); } catch (e) { return; }

        if (ev.WorkspacesChanged) {
            setWorkspaces(ev.WorkspacesChanged.workspaces);
        } else if (ev.WorkspaceActivated) {
            const id = ev.WorkspaceActivated.id;
            const focused = ev.WorkspaceActivated.focused;
            const target = workspaces.find(w => w.id === id);
            if (!target) return;
            setWorkspaces(workspaces.map(w => {
                const n = Object.assign({}, w);
                if (w.output === target.output) n.is_active = (w.id === id);
                if (focused) n.is_focused = (w.id === id);
                return n;
            }));
        } else if (ev.WorkspaceUrgencyChanged) {
            const u = ev.WorkspaceUrgencyChanged;
            setWorkspaces(workspaces.map(w => w.id === u.id ? Object.assign({}, w, { is_urgent: u.urgent }) : w));
        } else if (ev.WindowsChanged) {
            const m = {};
            for (const w of ev.WindowsChanged.windows) m[w.id] = w;
            setWindows(m);
        } else if (ev.WindowOpenedOrChanged) {
            const w = ev.WindowOpenedOrChanged.window;
            const m = {};
            for (const id in windows)
                m[id] = w.is_focused ? Object.assign({}, windows[id], { is_focused: false }) : windows[id];
            m[w.id] = w;
            setWindows(m);
        } else if (ev.WindowClosed) {
            const m = Object.assign({}, windows);
            delete m[ev.WindowClosed.id];
            setWindows(m);
        } else if (ev.WindowFocusChanged) {
            const id = ev.WindowFocusChanged.id;
            const m = {};
            for (const k in windows)
                m[k] = Object.assign({}, windows[k], { is_focused: windows[k].id === id });
            setWindows(m);
        }
    }

    Process {
        id: stream
        running: true
        command: ["niri", "msg", "--json", "event-stream"]
        stdout: SplitParser {
            onRead: line => root.handle(line)
        }
        onExited: retry.start()
    }

    Timer {
        id: retry
        interval: 1000
        onTriggered: stream.running = true
    }
}
