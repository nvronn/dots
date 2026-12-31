pragma Singleton
import QtQuick
import Quickshell
import Quickshell.Services.Pipewire
import qs.config

Singleton {
    id: root

    // output
    readonly property var sink: Pipewire.defaultAudioSink
    readonly property bool ready: (sink?.audio ?? null) !== null
    readonly property bool muted: sink?.audio?.muted ?? false
    readonly property real volume: sink?.audio?.volume ?? 0
    readonly property string icon: muted ? "volume-mute" : volume > 0.66 ? "volume-high" : volume > 0.33 ? "volume-medium" : "volume-low"

    // microphone
    readonly property var source: Pipewire.defaultAudioSource
    readonly property bool micReady: (source?.audio ?? null) !== null
    readonly property bool micMuted: source?.audio?.muted ?? false
    readonly property real micVolume: source?.audio?.volume ?? 0

    signal osdRequested
    signal micOsdRequested

    function step(direction) {
        if (!ready)
            return;
        sink.audio.muted = false;
        sink.audio.volume = Math.max(0, Math.min(1, volume + direction * Config.volumeStep));
        osdRequested();
    }

    function toggleMute() {
        if (ready)
            sink.audio.muted = !muted;
    }

    function notify() {
        if (ready && !settle.running)
            osdRequested();
    }

    onVolumeChanged: notify()
    onMutedChanged: notify()
    onMicMutedChanged: if (micReady && !settle.running)
        micOsdRequested()
    onSinkChanged: settle.restart()
    onSourceChanged: settle.restart()

    Timer {
        id: settle
        interval: 800
        running: true
    }

    PwObjectTracker {
        objects: [root.sink, root.source]
    }
}
