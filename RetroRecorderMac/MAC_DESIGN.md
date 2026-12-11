# Retro Recorder Mac

This folder is the first macOS interface target derived from the current RetroRecorder product.

## Interface direction

- Desktop three-column workspace: navigation, recording deck, and live transcript.
- Terminal-inspired olive monochrome palette with a restrained red recording action.
- Fixed desktop controls for input source, noise reduction, and recording format.
- Resizable waveform monitor with a clear standby/recording state.
- History and settings are first-class sections rather than modal screens.

The current target is an interactive UI prototype. iOS-only recording services, Live Activities, and WidgetKit code remain in the iOS target. The next implementation phase can connect the Mac view to a macOS audio engine and shared CloudKit store.
