import 'package:flutter/widgets.dart';
import 'package:kuick_studio_export_flutter/presentation/utils/responsive_layout.dart';
import 'package:kuick_studio_export_flutter/state/modals/logout_staff/logout_staff_bloc.dart';
import 'package:qlib/qlib.dart';

import 'mobile/logout_staff_mobile.dart';
import 'tablet/logout_staff_tablet.dart';
import 'desktop/logout_staff_desktop.dart';

class LogoutStaff extends StatelessWidget {
  const LogoutStaff({super.key});

  @override
  Widget build(BuildContext context) {
    return QBlocProvider<LogoutStaffBloc>(
      create: (context) => LogoutStaffBloc(),
      child: ResponsiveLayout(
        mobile: (_) => const LogoutStaffMobile(),
        tablet: (_) => const LogoutStaffTablet(),
        desktop: (_) => const LogoutStaffDesktop(),
      ),
    );
  }
}

