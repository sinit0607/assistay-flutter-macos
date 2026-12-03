import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';
import 'package:webview_flutter/webview_flutter.dart';
import 'web_video_player.dart';
import 'utils/q_video_controller.dart';

enum VideoType { direct, youtube, vimeo, instagram, dailymotion }

class CustomVideoPlayer extends StatefulWidget {
  final String? widgetId;
  final String? videoUrl;
  final bool autoPlay;
  final bool looping;
  final bool muted;
  final bool showControls;
  final Widget? placeholder;
  final Widget? errorWidget;
  final double? height;
  final double? width;
  final double aspectRatio;

  const CustomVideoPlayer({
    super.key,
    this.widgetId,
    required this.videoUrl,
    this.autoPlay = true,
    this.looping = true,
    this.muted = false,
    this.showControls = true,
    this.placeholder,
    this.errorWidget,
    this.height,
    this.width,
    required this.aspectRatio,
  });

  @override
  State<CustomVideoPlayer> createState() => _CustomVideoPlayerState();
}

class _CustomVideoPlayerState extends State<CustomVideoPlayer> implements QVideoController {
  VideoPlayerController? _controller;
  WebViewController? _webController;
  VideoType _videoType = VideoType.direct;
  bool _initialized = false;
  bool _hasError = false;
  bool _showControls = false;
  bool _isPlaying = false;
  bool _isMuted = false;
  double _lastVolume = 1.0;
  double _playbackSpeed = 1.0;
  bool _isFullscreen = false;
  String? _errorMessage;
  final List<VoidCallback> _pendingInitActions = [];
  Widget? _cachedVideoPlayer;

  @override
  void initState() {
    super.initState();
    _isMuted = widget.muted;
    _lastVolume = widget.muted ? 0.0 : 1.0;
    if (widget.widgetId != null && widget.widgetId!.isNotEmpty) {
      QVideoControllerRegistry.instance.register(widget.widgetId!, this);
    }
    _initVideo();
  }

  @override
  void didUpdateWidget(covariant CustomVideoPlayer oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.widgetId != widget.widgetId) {
      if (oldWidget.widgetId != null) {
        QVideoControllerRegistry.instance.unregister(oldWidget.widgetId!, this);
      }
      if (widget.widgetId != null && widget.widgetId!.isNotEmpty) {
        QVideoControllerRegistry.instance.register(widget.widgetId!, this);
      }
    }

    if (oldWidget.videoUrl != widget.videoUrl) {
      _disposeController();
      _webController = null;
      _initialized = false;
      _hasError = false;
      _initVideo();
    } else if (_initialized && _controller != null) {
      if (oldWidget.muted != widget.muted) {
        _isMuted = widget.muted;
        _controller!.setVolume(widget.muted ? 0 : 1);
      }
      if (oldWidget.looping != widget.looping) {
        _controller!.setLooping(widget.looping);
      }
    }
  }

  VideoType _detectVideoType(String url) {
    if (url.contains('youtube.com/') || url.contains('youtu.be/')) {
      return VideoType.youtube;
    } else if (url.contains('vimeo.com/')) {
      return VideoType.vimeo;
    } else if (url.contains('instagram.com/')) {
      return VideoType.instagram;
    } else if (url.contains('dailymotion.com/') || url.contains('dai.ly/')) {
      return VideoType.dailymotion;
    }
    return VideoType.direct;
  }

  String _getEmbedUrl(String url, VideoType type) {
    switch (type) {
      case VideoType.youtube:
        final regExp = RegExp(
            r'^.*((youtu.be\/)|(v\/)|(\/u\/\w\/)|(embed\/)|(watch\?))\??v?=?([^#&?]*).*');
        final match = regExp.firstMatch(url);
        final videoId = (match != null && match.group(7) != null) ? match.group(7) : '';
        return 'https://www.youtube.com/embed/$videoId?autoplay=${widget.autoPlay ? 1 : 0}&mute=${widget.muted ? 1 : 0}';
      case VideoType.vimeo:
        final regExp = RegExp(r'vimeo\.com\/(\d+)');
        final match = regExp.firstMatch(url);
        final videoId = (match != null) ? match.group(1) : '';
        return 'https://player.vimeo.com/video/$videoId?autoplay=${widget.autoPlay ? 1 : 0}&muted=${widget.muted ? 1 : 0}';
      case VideoType.instagram:
        final cleanUrl = url.split('?')[0];
        return '${cleanUrl.endsWith('/') ? cleanUrl : '$cleanUrl/'}embed/';
      case VideoType.dailymotion:
        final regExp = RegExp(r'(dailymotion\.com\/video\/|dai\.ly\/)([a-zA-Z0-9]+)');
        final match = regExp.firstMatch(url);
        final videoId = (match != null) ? match.group(2) : '';
        return 'https://www.dailymotion.com/embed/video/$videoId?autoplay=${widget.autoPlay ? 1 : 0}&mute=${widget.muted ? 1 : 0}';
      default:
        return url;
    }
  }

  Future<void> _initVideo() async {
    final url = widget.videoUrl ?? "";
    if (url.isEmpty) {
      setState(() {
        _hasError = true;
        _errorMessage = "Empty video URL";
      });
      return;
    }

    _videoType = _detectVideoType(url);

    if (_videoType == VideoType.direct) {
      await _initDirectVideo(url);
    } else {
      await _initWebVideo(url);
    }
  }

  Future<void> _initDirectVideo(String url) async {
    try {
      final controller = VideoPlayerController.networkUrl(Uri.parse(url));
      _controller = controller;

      await controller.initialize();

      if (!mounted) {
        _disposeController();
        return;
      }

      controller.addListener(_videoListener);
      await controller.setVolume(_isMuted ? 0 : _lastVolume);
      await controller.setLooping(widget.looping);

      if (widget.autoPlay) {
        await controller.play();
        _isPlaying = true;
      }

      setState(() {
        _initialized = true;
        _hasError = false;
      });

      for (final action in _pendingInitActions) {
        action();
      }
      _pendingInitActions.clear();
    } catch (e) {
      debugPrint("Video initialization error: $e");
      if (mounted) {
        setState(() {
          _hasError = true;
          _errorMessage = "Failed to load video: $e";
        });
      }
    }
  }

  Future<void> _initWebVideo(String url) async {
    try {
      final embedUrl = _getEmbedUrl(url, _videoType);
      
      final bool isMobile = !kIsWeb && (defaultTargetPlatform == TargetPlatform.android || defaultTargetPlatform == TargetPlatform.iOS);

      if (isMobile) {
        _webController = WebViewController()
          ..setJavaScriptMode(JavaScriptMode.unrestricted)
          ..setBackgroundColor(const Color(0x00000000))
          ..setNavigationDelegate(
            NavigationDelegate(
              onWebResourceError: (WebResourceError error) {
                debugPrint("WebView error: ${error.description}");
              },
            ),
          )
          ..loadRequest(Uri.parse(embedUrl));
      } else {
        debugPrint("WebView is not supported on this platform. Video URL: $embedUrl");
      }

      setState(() {
        _initialized = true;
        _hasError = false;
      });
    } catch (e) {
      debugPrint("WebView initialization error: $e");
      if (mounted) {
        setState(() {
          _hasError = true;
          _errorMessage = "Failed to load embedded player: $e";
        });
      }
    }
  }

  void _whenInitialized(VoidCallback action) {
    if (_initialized && _controller != null) {
      action();
    } else {
      _pendingInitActions.add(action);
    }
  }

  void _videoListener() {
    if (!mounted || _controller == null) return;
    final isPlaying = _controller!.value.isPlaying;
    if (_isPlaying != isPlaying) {
      setState(() {
        _isPlaying = isPlaying;
      });
    }
  }

  @override
  void play() {
    _whenInitialized(() async {
      await _controller?.play();
    });
  }

  @override
  void pause() {
    _whenInitialized(() async {
      await _controller?.pause();
    });
  }

  @override
  void stop() {
    _whenInitialized(() async {
      await _controller?.pause();
      await _controller?.seekTo(Duration.zero);
    });
  }

  @override
  void restart() {
    _whenInitialized(() async {
      await _controller?.seekTo(Duration.zero);
      await _controller?.play();
    });
  }

  @override
  void mute() {
    _isMuted = true;
    _whenInitialized(() async {
      await _controller?.setVolume(0.0);
    });
  }

  @override
  void unmute() {
    _isMuted = false;
    _whenInitialized(() async {
      final vol = _lastVolume > 0.0 ? _lastVolume : 1.0;
      await _controller?.setVolume(vol);
    });
  }

  @override
  void setVolume(dynamic volume) {
    if (volume == null) return;
    final raw = double.tryParse(volume.toString()) ?? 1.0;
    final double normalized = raw > 1.0 ? (raw / 100.0).clamp(0.0, 1.0) : raw.clamp(0.0, 1.0);
    _lastVolume = normalized;
    _isMuted = normalized == 0.0;
    _whenInitialized(() async {
      await _controller?.setVolume(normalized);
    });
  }

  @override
  void setPlaybackSpeed(double speed) {
    final clamped = speed.clamp(0.25, 3.0);
    _playbackSpeed = clamped;
    _whenInitialized(() async {
      await _controller?.setPlaybackSpeed(clamped);
    });
  }

  @override
  void seekTo(double seconds) {
    _whenInitialized(() async {
      final pos = Duration(milliseconds: (seconds * 1000).round());
      await _controller?.seekTo(pos);
    });
  }

  @override
  void seekForward(double seconds) {
    _whenInitialized(() async {
      final cur = _controller?.value.position ?? Duration.zero;
      final target = cur + Duration(milliseconds: (seconds * 1000).round());
      await _controller?.seekTo(target);
    });
  }

  @override
  void seekBackward(double seconds) {
    _whenInitialized(() async {
      final cur = _controller?.value.position ?? Duration.zero;
      final target = cur - Duration(milliseconds: (seconds * 1000).round());
      await _controller?.seekTo(target < Duration.zero ? Duration.zero : target);
    });
  }

  @override
  void toggleFullscreen() {
    if (!mounted) return;
    if (kIsWeb) {
      if (isWebVideoFullscreen()) {
        exitWebVideoFullscreen();
        _isFullscreen = false;
        return;
      }
      final handled = toggleWebVideoFullscreen(
        widgetId: widget.widgetId,
      );
      if (handled) {
        _isFullscreen = true;
        return;
      }
    }
    if (_isFullscreen) {
      exitFullscreen();
    } else {
      enterFullscreen();
    }
  }

  void enterFullscreen() {
    if (_isFullscreen) return;
    if (kIsWeb) {
      final handled = toggleWebVideoFullscreen(
        widgetId: widget.widgetId,
      );
      if (handled) {
        _isFullscreen = true;
        return;
      }
    }

    _isFullscreen = true;
    if (mounted) setState(() {});

    Navigator.of(context, rootNavigator: true).push(
      PageRouteBuilder(
        opaque: true,
        barrierDismissible: true,
        pageBuilder: (fullscreenContext, _, __) {
          return Scaffold(
            backgroundColor: Colors.black,
            body: SafeArea(
              child: Stack(
                children: [
                  Center(
                    child: AspectRatio(
                      aspectRatio: _controller?.value.aspectRatio ?? widget.aspectRatio,
                      child: _controller != null && _initialized
                          ? Stack(
                              alignment: Alignment.center,
                              children: [
                                VideoPlayer(_controller!),
                                if (widget.showControls) _controlsOverlay(),
                              ],
                            )
                          : const Center(
                              child: CircularProgressIndicator(color: Colors.white),
                            ),
                    ),
                  ),
                  Positioned(
                    top: 16,
                    right: 16,
                    child: IconButton(
                      icon: const Icon(Icons.fullscreen_exit, color: Colors.white, size: 32),
                      onPressed: () {
                        Navigator.of(fullscreenContext).pop();
                      },
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    ).then((_) {
      if (mounted) {
        setState(() {
          _isFullscreen = false;
          _cachedVideoPlayer = null;
        });
      }
    });
  }

  void exitFullscreen() {
    if (kIsWeb) {
      exitWebVideoFullscreen();
    } else {
      if (_isFullscreen && Navigator.of(context, rootNavigator: true).canPop()) {
        Navigator.of(context, rootNavigator: true).pop();
      }
    }
    _isFullscreen = false;
    _cachedVideoPlayer = null;
  }

  @override
  int getVolume() {
    if (_isMuted) return 0;
    final v = _controller?.value.volume ?? _lastVolume;
    return (v * 100).round();
  }

  @override
  int getDuration() {
    return _controller?.value.duration.inSeconds ?? 0;
  }

  @override
  int getPosition() {
    return _controller?.value.position.inSeconds ?? 0;
  }

  @override
  bool isPlaying() {
    return _controller?.value.isPlaying ?? _isPlaying;
  }

  @override
  bool isMuted() {
    return _isMuted || ((_controller?.value.volume ?? _lastVolume) == 0.0);
  }

  @override
  double getPlaybackSpeed() {
    return _controller?.value.playbackSpeed ?? _playbackSpeed;
  }

  void _togglePlayPause() {
    if (_controller == null || !_initialized) return;

    setState(() {
      if (_controller!.value.isPlaying) {
        _controller!.pause();
        _isPlaying = false;
      } else {
        _controller!.play();
        _isPlaying = true;
      }
    });
  }

  void _disposeController() {
    _controller?.removeListener(_videoListener);
    _controller?.dispose();
    _controller = null;
    _cachedVideoPlayer = null;
  }

  @override
  void dispose() {
    if (widget.widgetId != null && widget.widgetId!.isNotEmpty) {
      QVideoControllerRegistry.instance.unregister(widget.widgetId!, this);
    }
    _disposeController();
    super.dispose();
  }

  Widget _buildPlaceholder() {
    return widget.placeholder ??
        Container(
          color: Colors.black12,
          child: const Center(child: CircularProgressIndicator()),
        );
  }

  Widget _buildError() {
    if (widget.errorWidget != null) return widget.errorWidget!;
    if (!kDebugMode) return Container(color: Colors.black12);
    return Container(
      color: Colors.black12,
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.error_outline,
              size: 48,
              color: Colors.redAccent,
            ),
            const SizedBox(height: 8),
            Text(
              _errorMessage ?? 'Unable to load video',
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _controlsOverlay() {
    return MouseRegion(
      onEnter: (_) => setState(() => _showControls = true),
      onExit: (_) => setState(() => _showControls = false),
      child: AnimatedOpacity(
        opacity: _showControls || !_isPlaying ? 1 : 0,
        duration: const Duration(milliseconds: 250),
        child: Stack(
          children: [
            Container(color: Colors.black26),
            Center(
              child: IconButton(
                iconSize: 56,
                onPressed: _togglePlayPause,
                icon: _controller != null
                    ? ValueListenableBuilder<VideoPlayerValue>(
                        valueListenable: _controller!,
                        builder: (context, value, _) {
                          return Icon(
                            value.isPlaying ? Icons.pause : Icons.play_arrow,
                            color: Colors.white.withValues(alpha: 0.9),
                          );
                        },
                      )
                    : Icon(
                        _isPlaying ? Icons.pause : Icons.play_arrow,
                        color: Colors.white.withValues(alpha: 0.9),
                      ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    double aspectRatio = widget.aspectRatio;
    if (aspectRatio <= 0) {
      if (widget.width != null && widget.height != null && widget.height! > 0) {
        aspectRatio = widget.width! / widget.height!;
      } else {
        aspectRatio = 16 / 9;
      }
    }

    Widget player;
    if (_hasError) {
      player = _buildError();
    } else if (!_initialized) {
      player = _buildPlaceholder();
    } else if (_isFullscreen && !kIsWeb) {
      player = Container(
        color: Colors.black,
        child: const Center(
          child: CircularProgressIndicator(color: Colors.white),
        ),
      );
    } else if (_videoType == VideoType.direct) {
      if (_controller == null || !_initialized) {
        player = _buildPlaceholder();
      } else {
        _cachedVideoPlayer ??= KeyedSubtree(
          key: ValueKey('vp_${widget.widgetId ?? _controller.hashCode}'),
          child: VideoPlayer(_controller!),
        );
        player = Stack(
          alignment: Alignment.center,
          children: [
            _cachedVideoPlayer!,
            if (widget.showControls) _controlsOverlay(),
          ],
        );
      }
    } else {
      if (kIsWeb) {
        final String embedUrl = _getEmbedUrl(widget.videoUrl ?? "", _videoType);
        final String viewId = 'video-player-${widget.videoUrl.hashCode}-${DateTime.now().millisecondsSinceEpoch}';
        player = buildWebIframe(embedUrl, viewId);
      } else if (_webController != null) {
        player = WebViewWidget(controller: _webController!);
      } else {
        player = _buildError();
      }
    }

    return Container(
      alignment: Alignment.topLeft,
      child: SizedBox(
        height: widget.height,
        width: widget.width,
        child: AspectRatio(
          aspectRatio: aspectRatio,
          child: player,
        ),
      ),
    );
  }
}
