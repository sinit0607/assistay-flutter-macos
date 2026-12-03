import 'package:flutter/widgets.dart';
import 'package:kuick_studio_export_flutter/presentation/utils/responsive_layout.dart';
import 'package:kuick_studio_export_flutter/state/pages/add_staff/add_staff_bloc.dart';
import 'package:qlib/qlib.dart';

import 'mobile/add_staff_mobile.dart';
import 'tablet/add_staff_tablet.dart';
import 'desktop/add_staff_desktop.dart';

class AddStaff extends StatelessWidget {
  const AddStaff({super.key});

  @override
  Widget build(BuildContext context) {
    return QBlocProvider<AddStaffBloc>(
      create: (context) => AddStaffBloc(),
      child: ResponsiveLayout(
        mobile: (_) => const AddStaffMobile(),
        tablet: (_) => const AddStaffTablet(),
        desktop: (_) => const AddStaffDesktop(),
      ),
    );
  }
}

