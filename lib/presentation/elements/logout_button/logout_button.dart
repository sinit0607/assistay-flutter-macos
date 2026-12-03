import 'package:flutter/widgets.dart';
import 'package:kuick_studio_export_flutter/presentation/utils/responsive_layout.dart';
import 'package:kuick_studio_export_flutter/state/elements/logout_button/logout_button_bloc.dart';
import 'mobile/logout_button_mobile.dart';
import 'tablet/logout_button_tablet.dart';
import 'desktop/logout_button_desktop.dart';
import 'package:qlib/qlib.dart';

class LogoutButton extends StatefulWidget {
  final String? logoutButton;

  const LogoutButton({
    super.key,
    this.logoutButton,
  });

  @override
  State<LogoutButton> createState() => _LogoutButtonState();
}

class _LogoutButtonState extends State<LogoutButton> {
  late final LogoutButtonBloc _bloc;

  @override
  void initState() {
    super.initState();
    _bloc = LogoutButtonBloc(
      initialLogoutButton: widget.logoutButton,
    );
  }

  @override
  void didUpdateWidget(covariant LogoutButton oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.logoutButton != oldWidget.logoutButton) {
      _bloc.add(LogoutButtonLogoutButtonEvent(widget.logoutButton as dynamic));
    }
  }

  @override
  void dispose() {
    _bloc.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return QBlocProvider<LogoutButtonBloc>.value(
      value: _bloc,
      child: ResponsiveLayout(
        mobile: (_) => LogoutButtonMobile(),
        tablet: (_) => LogoutButtonTablet(),
        desktop: (_) => LogoutButtonDesktop(),
      ),
    );
  }
}

