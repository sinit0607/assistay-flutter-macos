import 'package:flutter/widgets.dart';
import 'package:kuick_studio_export_flutter/presentation/utils/responsive_layout.dart';
import 'package:kuick_studio_export_flutter/state/pages/staff_home/staff_home_bloc.dart';
import 'package:qlib/qlib.dart';

import 'mobile/staff_home_mobile.dart';
import 'tablet/staff_home_tablet.dart';
import 'desktop/staff_home_desktop.dart';

class StaffHome extends StatelessWidget {
  const StaffHome({super.key});

  @override
  Widget build(BuildContext context) {
    return QBlocProvider<StaffHomeBloc>(
      create: (context) => StaffHomeBloc(),
      child: ResponsiveLayout(
        mobile: (_) => const StaffHomeMobile(),
        tablet: (_) => const StaffHomeTablet(),
        desktop: (_) => const StaffHomeDesktop(),
      ),
    );
  }
}

