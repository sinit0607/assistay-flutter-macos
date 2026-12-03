import 'package:flutter/widgets.dart';
import 'package:kuick_studio_export_flutter/presentation/utils/responsive_layout.dart';
import 'package:kuick_studio_export_flutter/state/pages/staff_login/staff_login_bloc.dart';
import 'package:qlib/qlib.dart';

import 'mobile/staff_login_mobile.dart';
import 'tablet/staff_login_tablet.dart';
import 'desktop/staff_login_desktop.dart';

class StaffLogin extends StatelessWidget {
  const StaffLogin({super.key});

  @override
  Widget build(BuildContext context) {
    return QBlocProvider<StaffLoginBloc>(
      create: (context) => StaffLoginBloc(),
      child: ResponsiveLayout(
        mobile: (_) => const StaffLoginMobile(),
        tablet: (_) => const StaffLoginTablet(),
        desktop: (_) => const StaffLoginDesktop(),
      ),
    );
  }
}

