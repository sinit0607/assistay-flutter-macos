import 'dart:async';

import 'package:flutter/material.dart';

/// A rationale the app wants to show before an OS permission prompt, together
/// with the future the caller is waiting on.
class QRationaleRequest {
  final String title;
  final String message;
  final String icon;
  final Completer<bool> _answer;

  QRationaleRequest._(this.title, this.message, this.icon, this._answer);

  void allow() => _settle(true);
  void deny() => _settle(false);

  void _settle(bool value) {
    if (!_answer.isCompleted) _answer.complete(value);
    if (pendingPermissionRationale.value == this) {
      pendingPermissionRationale.value = null;
    }
  }
}

/// The rationale currently on screen, or null. [QPermissionRationaleHost]
/// listens to this — the actions run inside BLoC handlers, which have no
/// [BuildContext], so the UI is driven off a notifier like the recorder overlay.
final ValueNotifier<QRationaleRequest?> pendingPermissionRationale =
    ValueNotifier(null);

bool _hostMounted = false;

/// Ask the user for permission to ask: a pre-prompt explaining why the app
/// wants the permission, shown before the OS dialog the user can only answer
/// once. Returns true when they agree to continue.
///
/// Returns true without showing anything when no [QPermissionRationaleHost] is
/// mounted — a missing host must not strand the action on a future that can
/// never complete.
Future<bool> qShowPermissionRationale({
  String title = '',
  String message = '',
  String icon = '',
}) {
  if (!_hostMounted) return Future.value(true);

  // A rationale already on screen is answered as declined, so its caller is
  // never left waiting behind this one.
  pendingPermissionRationale.value?.deny();

  final answer = Completer<bool>();
  pendingPermissionRationale.value =
      QRationaleRequest._(title, message, icon, answer);
  return answer.future;
}

/// Renders the pending rationale above the app. Wrap the app's content with
/// this through `MaterialApp.builder`; the export injects it only for projects
/// whose actions ask for a rationale.
class QPermissionRationaleHost extends StatefulWidget {
  final Widget child;
  const QPermissionRationaleHost({super.key, required this.child});

  @override
  State<QPermissionRationaleHost> createState() =>
      _QPermissionRationaleHostState();
}

class _QPermissionRationaleHostState extends State<QPermissionRationaleHost> {
  @override
  void initState() {
    super.initState();
    _hostMounted = true;
  }

  @override
  void dispose() {
    _hostMounted = false;
    // Anything still waiting would wait forever once the host is gone.
    pendingPermissionRationale.value?.deny();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<QRationaleRequest?>(
      valueListenable: pendingPermissionRationale,
      builder: (context, request, _) {
        return Stack(
          children: [
            widget.child,
            if (request != null) _RationaleCard(request: request),
          ],
        );
      },
    );
  }
}

/// The pre-prompt itself. Colors come from the theme, so it follows whatever
/// the CMS defined and light/dark mode.
class _RationaleCard extends StatelessWidget {
  final QRationaleRequest request;
  const _RationaleCard({required this.request});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Positioned.fill(
      child: Material(
        color: Colors.black54,
        child: Center(
          child: Container(
            width: 320,
            margin: const EdgeInsets.all(24),
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: cs.surface,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (request.icon.isNotEmpty)
                  Text(request.icon, style: const TextStyle(fontSize: 40)),
                if (request.title.isNotEmpty) ...[
                  const SizedBox(height: 12),
                  Text(
                    request.title,
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                ],
                if (request.message.isNotEmpty) ...[
                  const SizedBox(height: 8),
                  Text(
                    request.message,
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                ],
                const SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    TextButton(
                      onPressed: request.deny,
                      child: const Text('Not now'),
                    ),
                    const SizedBox(width: 8),
                    FilledButton(
                      onPressed: request.allow,
                      child: const Text('Continue'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
