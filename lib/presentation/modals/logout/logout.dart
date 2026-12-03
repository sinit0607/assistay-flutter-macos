import 'package:flutter/widgets.dart';
import 'package:kuick_studio_export_flutter/presentation/utils/responsive_layout.dart';
import 'package:kuick_studio_export_flutter/state/modals/logout/logout_bloc.dart';
import 'package:qlib/qlib.dart';

import 'mobile/logout_mobile.dart';
import 'tablet/logout_tablet.dart';
import 'desktop/logout_desktop.dart';

class Logout extends StatelessWidget {
  const Logout({super.key});

  @override
  Widget build(BuildContext context) {
    return QBlocProvider<LogoutBloc>(
      create: (context) => LogoutBloc(),
      child: ResponsiveLayout(
        mobile: (_) => const LogoutMobile(),
        tablet: (_) => const LogoutTablet(),
        desktop: (_) => const LogoutDesktop(),
      ),
    );
  }
}

