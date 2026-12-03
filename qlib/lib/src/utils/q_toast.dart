import 'dart:async';

import 'package:flutter/foundation.dart' show kIsWeb, defaultTargetPlatform;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show HapticFeedback;

import '../reusable/snackbar/q_snackbar_enums.dart';

/// Resolves a CMS toast type name onto [CustomSnackBarType].
///
/// The CMS sends this as a free-form string (`toastType`), so accept the common
/// spellings and fall back to [CustomSnackBarType.info] rather than throwing on
/// something unexpected. The type does not style the toast body — that comes
/// from the CMS-designed component — it only decides the weight of an
/// `"auto"` haptic.
CustomSnackBarType qToastTypeFromName(String? name) {
  switch ((name ?? '').trim().toLowerCase()) {
    case 'success':
    case 'ok':
      return CustomSnackBarType.success;
    case 'danger':
    case 'error':
    case 'fail':
    case 'failure':
      return CustomSnackBarType.danger;
    case 'warning':
    case 'warn':
      return CustomSnackBarType.warning;
    default:
      return CustomSnackBarType.info;
  }
}

/// How the CMS expresses a toast's width.
///
/// `platformSettings.<platform>.toast.width` is either a number paired with a
/// `widthUnit` (`"360"` + `"px"`) or a CSS expression (`"calc(100% - 32px)"`).
/// Both forms are preserved rather than collapsed to a single number, because
/// the second one depends on the viewport and can only be resolved at runtime.
class QToastWidth {
  /// A fixed width in logical pixels.
  final double? px;

  /// Fill the available width, less [fillInset] on each side.
  final double? fillInset;

  const QToastWidth.px(double value) : px = value, fillInset = null;

  const QToastWidth.fill({double inset = 0.0})
      : px = null,
        fillInset = inset;

  /// Resolves to a concrete max width for [available].
  double resolve(double available) {
    if (px != null) return px! > available ? available : px!;
    final inset = fillInset ?? 0.0;
    final width = available - inset;
    return width < 0.0 ? 0.0 : width;
  }
}

/// One platform's toast presentation, read straight out of
/// `componentBody.platformSettings.<platform>.toast`.
///
/// Every field is nullable: a null means the CMS did not express an opinion for
/// this platform, so the caller's argument or qlib's default applies instead.
class QToastPlatformStyle {
  final Alignment? alignment;
  final QToastWidth? width;
  final Offset? offset;
  final bool? pauseOnHover;
  final bool? safeAreaBottom;
  final bool? hapticOnShow;
  final String? hapticType;

  /// The named platform pattern the CMS picked (`"capsule"`, `"snackbar"`, …).
  ///
  /// These only decide the toast's footprint when the CMS gave no explicit
  /// [width]: a Material snackbar spans the screen, an iOS capsule hugs its
  /// content. The body's own colours and shape come from the designed
  /// component, so nothing else is derived from them.
  final String? iosStyle;
  final String? androidStyle;

  const QToastPlatformStyle({
    this.alignment,
    this.width,
    this.offset,
    this.pauseOnHover,
    this.safeAreaBottom,
    this.hapticOnShow,
    this.hapticType,
    this.iosStyle,
    this.androidStyle,
  });

  /// The width to lay the toast out at, falling back to the platform pattern.
  QToastWidth? effectiveWidth() {
    if (width != null) return width;
    if (kIsWeb) return null;
    if (defaultTargetPlatform == TargetPlatform.android &&
        (androidStyle ?? '').trim().toLowerCase() == 'snackbar') {
      return const QToastWidth.fill();
    }
    // An iOS capsule shrink-wraps its content, which is already the default.
    return null;
  }
}

/// The CMS stores toast presentation once per platform target. A Flutter export
/// can run as any of them from the same source, so all three are carried into
/// the app and the right one is picked here at runtime.
class QToastPlatformSettings {
  final QToastPlatformStyle? app;
  final QToastPlatformStyle? web;
  final QToastPlatformStyle? desktop;

  const QToastPlatformSettings({this.app, this.web, this.desktop});

  /// The style for the platform this build is actually running on.
  ///
  /// Falls back through the other platforms rather than returning null, so a
  /// toast configured only for `web` still gets its width and anchor when the
  /// same project is run on a phone.
  QToastPlatformStyle? resolve() {
    if (kIsWeb) return web ?? desktop ?? app;
    switch (defaultTargetPlatform) {
      case TargetPlatform.iOS:
      case TargetPlatform.android:
        return app ?? web ?? desktop;
      case TargetPlatform.macOS:
      case TargetPlatform.windows:
      case TargetPlatform.linux:
      case TargetPlatform.fuchsia:
        return desktop ?? web ?? app;
    }
  }

  /// True when this build is running on a platform the CMS treats as "app".
  static bool get isAppTarget {
    if (kIsWeb) return false;
    return defaultTargetPlatform == TargetPlatform.iOS ||
        defaultTargetPlatform == TargetPlatform.android;
  }
}

/// Data for a single active toast managed by [_QToastOverlayState].
class _ToastSlot {
  final Key key = UniqueKey();
  final Widget view;
  final Duration duration;
  final bool autoDismiss;
  final bool nonBlocking;
  final bool swipeToDismiss;
  final bool showCloseButton;
  final Alignment alignment;
  final double? resolvedWidth;
  final Offset? offset;
  final bool pauseOnHover;
  final bool safeArea;
  final int stackIndex;

  _ToastSlot({
    required this.view,
    required this.duration,
    required this.autoDismiss,
    required this.nonBlocking,
    required this.swipeToDismiss,
    required this.showCloseButton,
    required this.alignment,
    required this.resolvedWidth,
    required this.offset,
    required this.pauseOnHover,
    required this.safeArea,
    required this.stackIndex,
  });
}

/// A global overlay that sits above the navigator, matching ReactJS's
/// approach of mounting toasts on `document.body` in a separate React root
/// outside the router tree. Place this in `MaterialApp.builder` so toasts
/// are never affected by route changes.
///
/// Toast widgets are built directly within this widget's subtree (not in a
/// separate [Overlay]), so they inherit all ancestor [InheritedWidget]s —
/// BlocProviders, Theme, MediaQuery, etc. — without explicit re-provision.
class QToastOverlay extends StatefulWidget {
  final Widget child;
  const QToastOverlay({super.key, required this.child});

  @override
  State<QToastOverlay> createState() => _QToastOverlayState();
}

class _QToastOverlayState extends State<QToastOverlay> {
  final List<_ToastSlot> _slots = [];

  @override
  void initState() {
    super.initState();
    QToast._overlayState = this;
  }

  @override
  void dispose() {
    if (QToast._overlayState == this) {
      QToast._overlayState = null;
    }
    super.dispose();
  }

  void _addToast(_ToastSlot slot) {
    if (!mounted) return;
    setState(() {
      _slots.add(slot);
    });
  }

  void _removeToast(_ToastSlot slot) {
    if (!mounted || !_slots.contains(slot)) return;
    setState(() {
      _slots.remove(slot);
    });
  }

  void _dismissAll() {
    if (!mounted || _slots.isEmpty) return;
    setState(() {
      _slots.clear();
    });
  }

  void _dismissOldest() {
    if (!mounted || _slots.isEmpty) return;
    setState(() {
      _slots.removeAt(0);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        widget.child,
        for (final slot in _slots)
          _QToastWidget(
            key: slot.key,
            view: slot.view,
            duration: slot.duration,
            autoDismiss: slot.autoDismiss,
            nonBlocking: slot.nonBlocking,
            swipeToDismiss: slot.swipeToDismiss,
            showCloseButton: slot.showCloseButton,
            alignment: slot.alignment,
            resolvedWidth: slot.resolvedWidth,
            offset: slot.offset,
            pauseOnHover: slot.pauseOnHover,
            safeArea: slot.safeArea,
            stackIndex: slot.stackIndex,
            onDismiss: () => _removeToast(slot),
          ),
      ],
    );
  }
}

class QToast {
  static _QToastOverlayState? _overlayState;

  /// Shows [view] as a toast, configured by the CMS.
  ///
  /// The toast is built directly inside [QToastOverlay]'s widget subtree,
  /// which lives above the navigator — completely decoupled from the route
  /// tree, matching ReactJS's `document.body` / `createRoot` pattern.
  /// Because the toast widgets are children of the overlay (not in a
  /// separate [Overlay]), they inherit all ancestor BlocProviders, Theme,
  /// MediaQuery, etc. automatically.
  static void show(
    BuildContext context,
    Widget view, {
    Duration duration = const Duration(seconds: 3),
    bool autoDismiss = true,
    bool nonBlocking = false,
    bool swipeToDismiss = false,
    bool showCloseButton = false,
    Alignment? alignment,
    String stacking = 'stack',
    int? maxVisible,
    CustomSnackBarType? type,
    bool actionButton = false,
    QToastPlatformSettings? platform,
    OverlayState? overlay,
  }) {
    final state = _overlayState;
    if (state == null || !state.mounted) return;

    final style = platform?.resolve();

    if (stacking == 'replace') {
      state._dismissAll();
    } else if (maxVisible != null && maxVisible > 0) {
      while (state._slots.length >= maxVisible) {
        state._dismissOldest();
      }
    }

    if ((style?.hapticOnShow ?? false) && QToastPlatformSettings.isAppTarget) {
      try {
        _fireHaptic(style?.hapticType, type);
      } catch (_) {}
    }

    final cmsWidth = style?.effectiveWidth();
    double? resolvedWidth;
    if (cmsWidth != null) {
      final screenWidth = MediaQuery.maybeSizeOf(context)?.width;
      if (screenWidth != null && screenWidth > 0) {
        resolvedWidth = cmsWidth.resolve(screenWidth);
      }
    }

    final slot = _ToastSlot(
      view: view,
      duration: duration,
      autoDismiss: autoDismiss,
      nonBlocking: nonBlocking,
      swipeToDismiss: swipeToDismiss,
      showCloseButton: showCloseButton || actionButton,
      alignment: alignment ?? style?.alignment ?? Alignment.bottomCenter,
      resolvedWidth: resolvedWidth,
      offset: style?.offset,
      pauseOnHover: style?.pauseOnHover ?? false,
      safeArea: style?.safeAreaBottom ?? true,
      stackIndex: state._slots.length,
    );
    state._addToast(slot);
  }

  /// Maps the CMS `hapticType` onto a Flutter haptic.
  ///
  /// `"auto"` means "match the severity of the message", so the toast type
  /// decides: an error gets a heavier tap than a success.
  static void _fireHaptic(String? hapticType, CustomSnackBarType? type) {
    var name = (hapticType ?? 'auto').trim().toLowerCase();
    if (name == 'auto') {
      switch (type ?? CustomSnackBarType.info) {
        case CustomSnackBarType.danger:
          name = 'heavy';
          break;
        case CustomSnackBarType.warning:
          name = 'medium';
          break;
        case CustomSnackBarType.success:
        case CustomSnackBarType.info:
          name = 'light';
          break;
      }
    }
    switch (name) {
      case 'heavy':
        HapticFeedback.heavyImpact();
        break;
      case 'medium':
        HapticFeedback.mediumImpact();
        break;
      case 'selection':
        HapticFeedback.selectionClick();
        break;
      case 'vibrate':
        HapticFeedback.vibrate();
        break;
      case 'none':
      case 'off':
        break;
      default:
        HapticFeedback.lightImpact();
        break;
    }
  }
}

class _QToastWidget extends StatefulWidget {
  final Widget view;
  final Alignment alignment;
  final int stackIndex;
  final Duration duration;
  final VoidCallback onDismiss;
  final bool autoDismiss;
  final bool nonBlocking;
  final bool swipeToDismiss;
  final bool showCloseButton;
  final double? resolvedWidth;
  final Offset? offset;
  final bool pauseOnHover;
  final bool safeArea;

  const _QToastWidget({
    super.key,
    required this.view,
    required this.duration,
    required this.onDismiss,
    required this.autoDismiss,
    required this.nonBlocking,
    required this.swipeToDismiss,
    required this.showCloseButton,
    required this.alignment,
    required this.stackIndex,
    required this.resolvedWidth,
    required this.offset,
    required this.pauseOnHover,
    required this.safeArea,
  });

  @override
  State<_QToastWidget> createState() => _QToastWidgetState();
}

class _QToastWidgetState extends State<_QToastWidget>
    with SingleTickerProviderStateMixin {
  static const Duration _transition = Duration(milliseconds: 300);

  late AnimationController _controller;
  late Animation<double> _opacity;
  late Animation<Offset> _slide;

  /// Auto-dismiss is driven by a real timer rather than `Future.delayed` so the
  /// CMS `pauseOnHover` setting can actually cancel and restart it.
  Timer? _dismissTimer;
  Duration _remaining = Duration.zero;
  DateTime? _startedAt;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: _transition);

    _opacity = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));

    _slide = Tween<Offset>(
      begin: const Offset(0.0, 0.2),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));

    _controller.forward();

    if (widget.autoDismiss) {
      _remaining = widget.duration - _transition;
      if (_remaining < Duration.zero) _remaining = Duration.zero;
      _startTimer();
    }
  }

  void _startTimer() {
    _startedAt = DateTime.now();
    _dismissTimer = Timer(_remaining, _dismissAnimated);
  }

  void _pauseTimer() {
    if (_dismissTimer == null) return;
    _dismissTimer!.cancel();
    _dismissTimer = null;
    final started = _startedAt;
    if (started != null) {
      _remaining -= DateTime.now().difference(started);
      if (_remaining < Duration.zero) _remaining = Duration.zero;
    }
  }

  void _resumeTimer() {
    if (!widget.autoDismiss || _dismissTimer != null) return;
    _startTimer();
  }

  void _dismissAnimated() {
    if (!mounted) return;
    _controller.reverse().then((_) {
      if (mounted) widget.onDismiss();
    });
  }

  @override
  void dispose() {
    _dismissTimer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    Widget content = widget.view;

    if (widget.showCloseButton) {
      content = Stack(
        clipBehavior: Clip.none,
        children: [
          widget.view,
          Positioned(
            top: 4,
            right: 4,
            child: Material(
              color: Colors.transparent,
              child: IconButton(
                icon: const Icon(Icons.close, size: 18),
                onPressed: _dismissAnimated,
              ),
            ),
          ),
        ],
      );
    }

    if (widget.swipeToDismiss) {
      content = Dismissible(
        key: UniqueKey(),
        direction: DismissDirection.horizontal,
        onDismissed: (_) => widget.onDismiss(),
        child: content,
      );
    }

    if (widget.resolvedWidth != null) {
      content = SizedBox(width: widget.resolvedWidth, child: content);
    }

    if (widget.pauseOnHover) {
      content = MouseRegion(
        onEnter: (_) => _pauseTimer(),
        onExit: (_) => _resumeTimer(),
        child: content,
      );
    }

    final offset = widget.offset ?? Offset.zero;
    final stackShift = widget.stackIndex * 72.0;

    Widget toastLayout = Align(
      // The CMS can anchor a toast (top-right, bottom-centre, ...); pinning it
      // here meant that choice was silently discarded on every export.
      alignment: widget.alignment,
      child: Padding(
        // The CMS offsets are measured from the anchored edges, so they are
        // applied on the side the toast is actually anchored to.
        padding: EdgeInsets.only(
          left: widget.alignment.x <= 0 ? 16.0 + offset.dx : 16.0,
          right: widget.alignment.x >= 0 ? 16.0 + offset.dx : 16.0,
          top: widget.alignment.y < 0 ? 16.0 + offset.dy + stackShift : 16.0,
          bottom: widget.alignment.y >= 0 ? 16.0 + offset.dy + stackShift : 16.0,
        ),
        child: SlideTransition(
          position: _slide,
          child: FadeTransition(
            opacity: _opacity,
            child: Material(color: Colors.transparent, child: content),
          ),
        ),
      ),
    );

    if (widget.safeArea) {
      toastLayout = SafeArea(child: toastLayout);
    }

    if (widget.nonBlocking) {
      return Stack(
        children: [
          const ModalBarrier(dismissible: false, color: Colors.transparent),
          toastLayout,
        ],
      );
    }

    return toastLayout;
  }
}
