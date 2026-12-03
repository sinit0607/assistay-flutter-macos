import 'package:flutter/material.dart';
import 'q_audio_recorder.dart';

/// Global overlay for the audio-recording utility. Renders the recording
/// indicator + timer while a recording is in progress, and a playback preview
/// after a Stop that requested it.
///
/// Wrap the app's content with this via `MaterialApp.builder` so it sits above
/// every screen — the Start/Stop actions run in BLoC handlers with no
/// [BuildContext], so the UI is driven purely off [QAudioRecorder]'s notifiers.
///
/// All colors are resolved from [Theme.of(context).colorScheme] so the overlay
/// automatically adapts to light/dark mode and any CMS-defined theme.
class QAudioRecorderOverlay extends StatelessWidget {
  final Widget child;
  const QAudioRecorderOverlay({super.key, required this.child});

  static String _fmt(Duration d) {
    final m = d.inMinutes.remainder(60).toString().padLeft(2, '0');
    final s = d.inSeconds.remainder(60).toString().padLeft(2, '0');
    return '$m:$s';
  }

  @override
  Widget build(BuildContext context) {
    final rec = QAudioRecorder.instance;
    final cs = Theme.of(context).colorScheme;
    return Stack(
      children: [
        child,
        // Recording indicator + timer (top-center).
        ValueListenableBuilder<bool>(
          valueListenable: rec.isRecording,
          builder: (context, recording, _) {
            if (!recording || !rec.showIndicator) {
              return const SizedBox.shrink();
            }
            return Positioned(
              top: MediaQuery.of(context).padding.top + 12,
              left: 0,
              right: 0,
              child: Center(
                child: Material(
                  color: Colors.transparent,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: cs.surface.withValues(alpha: 0.85),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          width: 10,
                          height: 10,
                          decoration: BoxDecoration(
                            color: cs.error,
                            shape: BoxShape.circle,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Text(
                          'Recording',
                          style: TextStyle(color: cs.onSurface, fontSize: 13),
                        ),
                        if (rec.showTimer)
                          ValueListenableBuilder<Duration>(
                            valueListenable: rec.elapsed,
                            builder: (context, d, _) => Padding(
                              padding: const EdgeInsets.only(left: 8),
                              child: Text(
                                _fmt(d),
                                style: TextStyle(
                                  color: cs.onSurface,
                                  fontSize: 13,
                                ),
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                ),
              ),
            );
          },
        ),
        // Playback preview (bottom).
        ValueListenableBuilder<bool>(
          valueListenable: rec.previewVisible,
          builder: (context, visible, _) {
            if (!visible) return const SizedBox.shrink();
            return Positioned(
              bottom: MediaQuery.of(context).padding.bottom + 16,
              left: 16,
              right: 16,
              child: Material(
                color: Colors.transparent,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: cs.surface.withValues(alpha: 0.9),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    children: [
                      IconButton(
                        icon: Icon(Icons.play_arrow, color: cs.onSurface),
                        onPressed: rec.playLast,
                      ),
                      Expanded(
                        child: Text(
                          'Recording ready',
                          style: TextStyle(color: cs.onSurface, fontSize: 13),
                        ),
                      ),
                      IconButton(
                        icon: Icon(Icons.close, color: cs.onSurface),
                        onPressed: rec.dismissPreview,
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ],
    );
  }
}
