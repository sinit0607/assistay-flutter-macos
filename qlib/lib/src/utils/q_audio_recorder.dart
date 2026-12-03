import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:record/record.dart';
import 'package:audioplayers/audioplayers.dart';
import 'package:path_provider/path_provider.dart';

/// Global audio-recording service backing the CMS "Start / Stop Audio Recording"
/// utility actions.
///
/// Wraps the `record` package (mic capture across web/mobile/desktop) and
/// `audioplayers` (playback preview). State is exposed via [ValueNotifier]s so a
/// global overlay ([QAudioRecorderOverlay]) can render the recording indicator,
/// timer and playback preview without the action handler needing a
/// [BuildContext] (handlers run inside BLoC events, which have none).
class QAudioRecorder {
  QAudioRecorder._();
  static final QAudioRecorder instance = QAudioRecorder._();

  final AudioRecorder _recorder = AudioRecorder();
  final AudioPlayer _player = AudioPlayer();
  Timer? _ticker;

  /// True while a recording is in progress.
  final ValueNotifier<bool> isRecording = ValueNotifier<bool>(false);

  /// Elapsed recording time — drives the on-screen timer.
  final ValueNotifier<Duration> elapsed = ValueNotifier<Duration>(Duration.zero);

  /// True when the playback preview should be shown (after a stop that requested
  /// it). The overlay listens to this.
  final ValueNotifier<bool> previewVisible = ValueNotifier<bool>(false);

  /// Path (native/desktop) or blob URL (web) of the last finished recording.
  String? _lastPath;

  /// The last finished recording's location (temp-dir file on native, blob URL
  /// on web) — the CMS "Store File Path In" is default-location-only, so this
  /// getter is how in-app code reaches the recording.
  String? get lastRecordingPath => _lastPath;

  // Visual-feedback options from the CMS Start action, read by the overlay.
  bool showIndicator = true;
  bool showTimer = true;
  int? indicatorColorValue; // ARGB int; null uses the default red.

  int _bitRateFor(String? quality) {
    final q = (quality ?? '').toLowerCase();
    if (q.contains('low')) return 32000;
    if (q.contains('medium')) return 64000;
    return 128000; // High / default
  }

  Future<String> _nativePath() async {
    final dir = await getTemporaryDirectory();
    return '${dir.path}/recording_${DateTime.now().millisecondsSinceEpoch}.m4a';
  }

  /// Start recording. Returns false if mic permission is denied or a recording
  /// is already running. When [maxDurationSec] is set the recording auto-stops
  /// at that limit.
  Future<bool> start({
    String? quality,
    int? maxDurationSec,
    bool showIndicator = true,
    bool showTimer = true,
    int? indicatorColorValue,
  }) async {
    if (isRecording.value) return false;
    if (!await _recorder.hasPermission()) return false;

    this.showIndicator = showIndicator;
    this.showTimer = showTimer;
    this.indicatorColorValue = indicatorColorValue;

    final config = RecordConfig(
      encoder: AudioEncoder.aacLc,
      bitRate: _bitRateFor(quality),
    );
    // Web ignores the path (stop returns a blob URL); native needs a real file.
    final path = kIsWeb ? '' : await _nativePath();
    await _recorder.start(config, path: path);

    _lastPath = null;
    previewVisible.value = false;
    elapsed.value = Duration.zero;
    isRecording.value = true;

    _ticker?.cancel();
    _ticker = Timer.periodic(const Duration(seconds: 1), (_) {
      elapsed.value = elapsed.value + const Duration(seconds: 1);
      if (maxDurationSec != null && elapsed.value.inSeconds >= maxDurationSec) {
        stop();
      }
    });
    return true;
  }

  /// Stop recording and return the file path (native) or blob URL (web).
  /// When [showPlaybackPreview] is true and a recording exists, the preview
  /// overlay is shown.
  Future<String?> stop({bool showPlaybackPreview = false}) async {
    if (!isRecording.value) return _lastPath;
    _ticker?.cancel();
    _ticker = null;
    final path = await _recorder.stop();
    isRecording.value = false;
    _lastPath = path;
    previewVisible.value = showPlaybackPreview && path != null && path.isNotEmpty;
    return path;
  }

  /// Play the most recent recording — used by the playback preview.
  Future<void> playLast() async {
    final p = _lastPath;
    if (p == null || p.isEmpty) return;
    await _player.stop();
    await _player.play(kIsWeb ? UrlSource(p) : DeviceFileSource(p));
  }

  /// Dismiss the playback preview overlay.
  void dismissPreview() {
    _player.stop();
    previewVisible.value = false;
  }
}
