import 'package:flutter/widgets.dart';
import 'package:kuick_studio_export_flutter/presentation/utils/responsive_layout.dart';
import 'package:kuick_studio_export_flutter/state/pages/edit_staff/edit_staff_bloc.dart';
import 'package:qlib/qlib.dart';

import 'mobile/edit_staff_mobile.dart';
import 'tablet/edit_staff_tablet.dart';
import 'desktop/edit_staff_desktop.dart';

class EditStaff extends StatelessWidget {
  const EditStaff({super.key});

  @override
  Widget build(BuildContext context) {
    return QBlocProvider<EditStaffBloc>(
      create: (context) => EditStaffBloc(),
      child: ResponsiveLayout(
        mobile: (_) => const EditStaffMobile(),
        tablet: (_) => const EditStaffTablet(),
        desktop: (_) => const EditStaffDesktop(),
      ),
    );
  }
}

