import 'package:flutter/material.dart';
import 'package:qlib/qlib.dart';

/// Shared route observer that lets a [QForm] detect when its page is navigated
/// away from. Navigation is push-based, so the form page is NOT disposed when
/// another page is pushed on top — without this signal the collected data would
/// linger and reappear when the form is re-entered.
///
/// Must be registered on the app's navigator. It is wired up automatically in
/// the generated `routes.dart` via `GoRouterAdapter.init(observers: [...])`.
/// Typed to `PageRoute` so only real page navigations trigger it — opening a
/// dialog or bottom sheet (a `PopupRoute`, not a `PageRoute`) does not clear
/// the form.
final RouteObserver<PageRoute<dynamic>> qFormRouteObserver =
    RouteObserver<PageRoute<dynamic>>();

class QForm extends QStatefulWidget {
  final List<QWidget> children;
  final GlobalKey<FormState>? formKey;
  final String? formId;
  final AutovalidateMode? autovalidateMode;

  const QForm({
    super.key,
    super.actions,
    super.pseudoState,
    required this.children,
    this.formKey,
    this.formId,
    this.autovalidateMode,
  });

  @override
  State<QForm> createState() => _QFormInternalState();
}

class _QFormInternalState extends QState<QForm> with RouteAware {
  late GlobalKey<FormState> _effectiveKey;

  @override
  void initState() {
    super.initState();
    _effectiveKey = widget.formKey ?? GlobalKey<FormState>();
    if (widget.formId != null) {
      QFormManager().registerForm(widget.formId!, _effectiveKey);
    }
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Subscribe to this page's route so we hear when another page is pushed on
    // top of it (didPushNext). Only PageRoutes are observed, so dialogs/sheets
    // don't count. Re-subscribing with the same (this, route) is a no-op.
    final route = ModalRoute.of(context);
    if (route is PageRoute) {
      qFormRouteObserver.subscribe(this, route);
    }
  }

  @override
  void dispose() {
    qFormRouteObserver.unsubscribe(this);
    if (widget.formId != null) {
      // Pass our key so we only remove our own registration — a newer form
      // (e.g. the mobile layout after a desktop->mobile swap) that already
      // re-registered this formId must not be clobbered.
      QFormManager().unregisterForm(widget.formId!, _effectiveKey);
    }
    super.dispose();
  }

  /// Another page was pushed on top of this form's page — i.e. the user
  /// navigated away (drawer, button, link) WITHOUT submitting. Clear the
  /// collected data so re-entering the form starts fresh, matching the web
  /// behaviour. (A responsive layout swap rebuilds the widget without a route
  /// change, so it does not trigger this and keeps the in-progress data.)
  @override
  void didPushNext() {
    QFormManager().clearFormData(widget.formId);
  }

  @override
  Widget buildWidget(BuildContext context, QPseudoStateStyle activeState) {
    return Form(
      key: _effectiveKey,
      autovalidateMode: widget.autovalidateMode,
      child: QFlex(
        pseudoState: QPseudoState(
          normal: activeState
        ),
        children: widget.children,
      ),
    );
  }
}
