import 'package:flutter/foundation.dart' show kIsWeb, defaultTargetPlatform;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show LogicalKeyboardKey;

/// A length from the CMS: a number and a unit. `px` is used as given; `vh`, `vw`
/// and `%` are a share of the screen height / width (a dialog has no parent to
/// measure a percentage against).
class QDialogLength {
  final double value;
  final String unit;

  const QDialogLength(this.value, [this.unit = 'px']);

  /// [screenExtent] is the screen height for heights and offsets from the top or
  /// bottom, and the screen width for widths and offsets from the left or right.
  double resolve(double screenExtent) {
    switch (unit) {
      case 'vh':
      case 'vw':
      case '%':
        return screenExtent * value / 100;
      default:
        return value;
    }
  }
}

/// Distance of the dialog from each screen edge, as set by the CMS Position.
class QDialogOffset {
  final QDialogLength? top;
  final QDialogLength? left;
  final QDialogLength? right;
  final QDialogLength? bottom;

  const QDialogOffset({this.top, this.left, this.right, this.bottom});

  EdgeInsets resolve(Size screen) => EdgeInsets.only(
        top: top?.resolve(screen.height) ?? 0,
        left: left?.resolve(screen.width) ?? 0,
        right: right?.resolve(screen.width) ?? 0,
        bottom: bottom?.resolve(screen.height) ?? 0,
      );
}

/// One platform's presentation of an alert dialog, from the CMS Platform Settings
/// panel. Anything left null keeps the dialog's default.
class QDialogPlatformStyle {
  final QDialogLength? width;
  final QDialogLength? minHeight;
  final QDialogLength? maxHeight;
  final double? borderRadius;

  /// `#AARRGGBB` (or `#RRGGBB`), as the CMS colour picker writes it.
  final String? backdropColor;

  /// 0..1; replaces the backdrop colour's own alpha when set.
  final double? backdropOpacity;
  final bool? closeOnEsc;
  final bool? closeOnOutsideClick;

  const QDialogPlatformStyle({
    this.width,
    this.minHeight,
    this.maxHeight,
    this.borderRadius,
    this.backdropColor,
    this.backdropOpacity,
    this.closeOnEsc,
    this.closeOnOutsideClick,
  });
}

/// The CMS stores a dialog's presentation once per platform target. A Flutter
/// export can run as any of them from the same source, so all three are carried
/// into the app and the right one is picked here at runtime (same convention as
/// [QToastPlatformSettings]).
class QDialogPlatformSettings {
  final QDialogPlatformStyle? app;
  final QDialogPlatformStyle? web;
  final QDialogPlatformStyle? desktop;

  const QDialogPlatformSettings({this.app, this.web, this.desktop});

  QDialogPlatformStyle? resolve() {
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
}

/// How an alert dialog enters (and, mirrored, leaves).
enum QDialogAnimationKind {
  fade,
  fadeIn,
  fadeOut,
  slideUp,
  slideDown,
  slideLeft,
  slideRight,
  scaleIn,
  scaleOut,
  scaleCenter,
  bounceIn,
  bounceOut,
  flipX,
  flipY,
  rotateIn,
  rotateOut,
  easing,
}

/// A resolved CMS animation preset: the motion, plus the curve it plays on.
class QDialogAnimation {
  final QDialogAnimationKind kind;
  final Curve curve;
  const QDialogAnimation(this.kind, [this.curve = Curves.easeOut]);
}

/// Reads a CMS animation preset name — "Slide — Slide Up" in the panel, or a
/// key like `slide_up` — into a [QDialogAnimation]. Case and punctuation are
/// ignored, so both spellings match. Null for an empty or unknown preset, which
/// leaves the plain fade.
QDialogAnimation? qDialogAnimationFor(String? preset) {
  final key = (preset ?? '').toLowerCase().replaceAll(RegExp(r'[^a-z0-9]'), '');
  if (key.isEmpty) return null;
  bool has(String token) => key.contains(token);

  // Easing presets change the curve of the default fade-and-scale.
  if (has('easeinout')) return const QDialogAnimation(QDialogAnimationKind.easing, Curves.easeInOut);
  if (has('easein')) return const QDialogAnimation(QDialogAnimationKind.easing, Curves.easeIn);
  if (has('easeout')) return const QDialogAnimation(QDialogAnimationKind.easing, Curves.easeOut);
  if (has('linear')) return const QDialogAnimation(QDialogAnimationKind.easing, Curves.linear);
  if (has('spring')) return const QDialogAnimation(QDialogAnimationKind.easing, Curves.elasticOut);
  if (has('ease')) return const QDialogAnimation(QDialogAnimationKind.easing, Curves.ease);

  if (has('fadein')) return const QDialogAnimation(QDialogAnimationKind.fadeIn);
  if (has('fadeout')) return const QDialogAnimation(QDialogAnimationKind.fadeOut);
  if (has('fade')) return const QDialogAnimation(QDialogAnimationKind.fade);

  if (has('slideup')) return const QDialogAnimation(QDialogAnimationKind.slideUp);
  if (has('slidedown')) return const QDialogAnimation(QDialogAnimationKind.slideDown);
  if (has('slideleft')) return const QDialogAnimation(QDialogAnimationKind.slideLeft);
  if (has('slideright')) return const QDialogAnimation(QDialogAnimationKind.slideRight);

  if (has('scalein')) return const QDialogAnimation(QDialogAnimationKind.scaleIn);
  if (has('scaleout')) return const QDialogAnimation(QDialogAnimationKind.scaleOut);
  if (has('scalecenter')) return const QDialogAnimation(QDialogAnimationKind.scaleCenter);

  if (has('bouncein')) return const QDialogAnimation(QDialogAnimationKind.bounceIn, Curves.bounceOut);
  if (has('bounceout')) return const QDialogAnimation(QDialogAnimationKind.bounceOut, Curves.easeIn);

  if (has('flipx')) return const QDialogAnimation(QDialogAnimationKind.flipX);
  if (has('flipy')) return const QDialogAnimation(QDialogAnimationKind.flipY);

  if (has('rotatein')) return const QDialogAnimation(QDialogAnimationKind.rotateIn);
  if (has('rotateout')) return const QDialogAnimation(QDialogAnimationKind.rotateOut);

  return null;
}

/// `#RGB`, `#RRGGBB` or `#AARRGGBB` to a [Color]; null when it isn't one.
Color? qDialogColor(String? hex) {
  var s = (hex ?? '').trim().replaceFirst('#', '');
  if (!RegExp(r'^[0-9a-fA-F]+$').hasMatch(s)) return null;
  if (s.length == 3) s = s.split('').map((c) => '$c$c').join();
  if (s.length == 6) s = 'FF$s';
  if (s.length != 8) return null;
  return Color(int.parse(s, radix: 16));
}

/// The scrim behind the dialog: the CMS backdrop colour with its Opacity applied,
/// or the long-standing black at 40% when the CMS set neither.
Color qDialogScrim(QDialogPlatformStyle? style) {
  final base = qDialogColor(style?.backdropColor);
  final opacity = style?.backdropOpacity;
  if (base == null && opacity == null) return Colors.black.withValues(alpha: 0.4);
  final color = base ?? Colors.black;
  return opacity == null ? color : color.withValues(alpha: opacity.clamp(0.0, 1.0));
}

class QDialog {
  /// Shows [view] as a dialog.
  ///
  /// With no options (or only [alignment]) this is the default dialog: a dimmed
  /// screen, the view at [alignment], at most 600 wide and 95% of the screen high,
  /// scrollable, closed by a tap outside. Any other option switches to the
  /// configurable one used by the CMS Alert Dialog action:
  ///   [nonDismissible]     nothing closes it except an explicit dismiss
  ///   [barrierDismissible] a tap outside closes it (the CMS "Barrier Dismissible")
  ///   [showCloseButton]    the corner close button
  ///   [alignment], [offset] where it sits
  ///   [platform]           size, radius, backdrop, ESC / outside-click per platform
  ///   [animation]          a CMS preset name, see [qDialogAnimationFor]
  /// The returned future completes when it closes, with whatever was popped.
  static Future<T?> show<T>(
    BuildContext context,
    Widget view, {
    bool nonDismissible = false,
    bool barrierDismissible = true,
    bool showCloseButton = true,
    Alignment alignment = Alignment.center,
    QDialogOffset? offset,
    QDialogPlatformSettings? platform,
    String? animation,
    Duration? duration,
  }) {
    final configured = nonDismissible ||
        !barrierDismissible ||
        !showCloseButton ||
        offset != null ||
        platform != null ||
        animation != null ||
        duration != null;

    if (!configured) {
      final route = RawDialogRoute<T>(
        barrierDismissible: true,
        barrierLabel: 'Dismiss',
        barrierColor: Colors.black54,
        transitionDuration: const Duration(milliseconds: 200),
        pageBuilder: (dialogContext, animation, secondaryAnimation) {
          return SafeArea(
            child: Align(
              alignment: alignment,
              child: Material(
                color: Colors.transparent,
                child: ConstrainedBox(
                  constraints: BoxConstraints(
                    maxWidth: 600,
                    maxHeight: MediaQuery.sizeOf(dialogContext).height * 0.95,
                  ),
                  child: SingleChildScrollView(
                    child: view,
                  ),
                ),
              ),
            ),
          );
        },
        transitionBuilder: (context, animation, secondaryAnimation, child) {
          return FadeTransition(
            opacity: CurvedAnimation(parent: animation, curve: Curves.easeOut),
            child: child,
          );
        },
      );
      return Navigator.of(context, rootNavigator: true).push<T>(route);
    }

    final style = platform?.resolve();
    final canClickOutside =
        !nonDismissible && barrierDismissible && (style?.closeOnOutsideClick ?? true);
    final canEsc = !nonDismissible && (style?.closeOnEsc ?? true);
    final resolvedAnimation = qDialogAnimationFor(animation);

    return showGeneralDialog<T>(
      context: context,
      barrierDismissible: canClickOutside,
      barrierLabel: MaterialLocalizations.of(context).modalBarrierDismissLabel,
      barrierColor: qDialogScrim(style),
      transitionDuration:
          duration ?? Duration(milliseconds: resolvedAnimation == null ? 150 : 300),
      pageBuilder: (ctx, _, __) => _QDialogShell(
        canEsc: canEsc,
        showCloseButton: showCloseButton,
        alignment: alignment,
        offset: offset,
        style: style,
        child: view,
      ),
      transitionBuilder: (ctx, anim, _, child) =>
          _transition(resolvedAnimation, anim, child, alignment),
    );
  }

  static void dismiss(BuildContext context) {
    if (Navigator.of(context, rootNavigator: true).canPop()) {
      Navigator.of(context, rootNavigator: true).pop();
    }
  }

  /// Both directions come from one animation: the open plays it forward and the
  /// close plays it back. An "In" preset animates only the open and a "Out" preset
  /// only the close (the other direction snaps), via a [Threshold] curve.
  static Widget _transition(
    QDialogAnimation? a,
    Animation<double> anim,
    Widget child,
    Alignment alignment,
  ) {
    if (a == null) return FadeTransition(opacity: anim, child: child);

    final snapClose = const Threshold(0.0);
    final inOnly = {
      QDialogAnimationKind.fadeIn,
      QDialogAnimationKind.scaleIn,
      QDialogAnimationKind.bounceIn,
      QDialogAnimationKind.rotateIn,
    }.contains(a.kind);
    final outOnly = {
      QDialogAnimationKind.fadeOut,
      QDialogAnimationKind.scaleOut,
      QDialogAnimationKind.bounceOut,
      QDialogAnimationKind.rotateOut,
    }.contains(a.kind);

    final t = CurvedAnimation(
      parent: anim,
      curve: outOnly ? snapClose : a.curve,
      reverseCurve: inOnly ? snapClose : a.curve.flipped,
    );

    switch (a.kind) {
      case QDialogAnimationKind.fade:
      case QDialogAnimationKind.fadeIn:
      case QDialogAnimationKind.fadeOut:
        return FadeTransition(opacity: t, child: child);
      case QDialogAnimationKind.slideUp:
        return _slide(t, const Offset(0, 1), child);
      case QDialogAnimationKind.slideDown:
        return _slide(t, const Offset(0, -1), child);
      case QDialogAnimationKind.slideLeft:
        return _slide(t, const Offset(1, 0), child);
      case QDialogAnimationKind.slideRight:
        return _slide(t, const Offset(-1, 0), child);
      case QDialogAnimationKind.scaleIn:
      case QDialogAnimationKind.scaleOut:
      case QDialogAnimationKind.bounceIn:
      case QDialogAnimationKind.bounceOut:
        return ScaleTransition(scale: t, alignment: alignment, child: child);
      case QDialogAnimationKind.scaleCenter:
        return ScaleTransition(scale: t, alignment: Alignment.center, child: child);
      case QDialogAnimationKind.flipX:
      case QDialogAnimationKind.flipY:
        final isX = a.kind == QDialogAnimationKind.flipX;
        return AnimatedBuilder(
          animation: t,
          child: child,
          builder: (context, c) {
            final angle = (1 - t.value) * 1.5707963; // 90deg edge-on -> flat
            final m = Matrix4.identity()..setEntry(3, 2, 0.001);
            isX ? m.rotateX(angle) : m.rotateY(angle);
            return Opacity(
              opacity: t.value.clamp(0.0, 1.0),
              child: Transform(transform: m, alignment: Alignment.center, child: c),
            );
          },
        );
      case QDialogAnimationKind.rotateIn:
      case QDialogAnimationKind.rotateOut:
        return RotationTransition(
          turns: Tween<double>(begin: -0.25, end: 0).animate(t),
          child: FadeTransition(opacity: t, child: child),
        );
      case QDialogAnimationKind.easing:
        return FadeTransition(
          opacity: t,
          child: ScaleTransition(
            scale: Tween<double>(begin: 0.9, end: 1).animate(t),
            child: child,
          ),
        );
    }
  }

  static Widget _slide(Animation<double> t, Offset from, Widget child) =>
      SlideTransition(
        position: Tween<Offset>(begin: from, end: Offset.zero).animate(t),
        child: FadeTransition(opacity: t, child: child),
      );
}

class _QDialogShell extends StatelessWidget {
  final bool canEsc;
  final bool showCloseButton;
  final Alignment alignment;
  final QDialogOffset? offset;
  final QDialogPlatformStyle? style;
  final Widget child;

  const _QDialogShell({
    required this.canEsc,
    required this.showCloseButton,
    required this.alignment,
    required this.offset,
    required this.style,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    final screen = MediaQuery.of(context).size;
    final s = style;

    Widget content = child;
    if (s?.borderRadius != null && s!.borderRadius! > 0) {
      content = ClipRRect(borderRadius: BorderRadius.circular(s.borderRadius!), child: content);
    }
    final minH = s?.minHeight?.resolve(screen.height);
    final maxH = s?.maxHeight?.resolve(screen.height);
    if (minH != null || maxH != null) {
      content = ConstrainedBox(
        constraints: BoxConstraints(minHeight: minH ?? 0, maxHeight: maxH ?? double.infinity),
        child: content,
      );
    }
    final width = s?.width?.resolve(screen.width);
    if (width != null) content = SizedBox(width: width, child: content);

    final escape = SingleActivator(LogicalKeyboardKey.escape);
    return Shortcuts(
      // Escape does nothing here unless the CMS allows it; an explicit binding
      // below pops. Without this a platform default could close a dialog the CMS
      // marked as not closable.
      shortcuts: {escape: const DoNothingIntent()},
      child: CallbackShortcuts(
        bindings: {
          if (canEsc) escape: () => Navigator.of(context).maybePop(),
        },
        child: Focus(
          autofocus: true,
          child: Material(
            type: MaterialType.transparency,
            child: SafeArea(
              child: Stack(
                children: [
                  Padding(
                    padding: offset?.resolve(screen) ?? EdgeInsets.zero,
                    child: Align(alignment: alignment, child: content),
                  ),
                  if (showCloseButton)
                    Positioned(
                      right: 20,
                      top: 20,
                      child: InkWell(
                        onTap: () => Navigator.pop(context),
                        child: const Icon(Icons.close, color: Colors.white),
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
