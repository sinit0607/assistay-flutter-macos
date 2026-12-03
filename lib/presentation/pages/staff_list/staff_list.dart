import 'package:flutter/widgets.dart';
import 'package:kuick_studio_export_flutter/presentation/utils/responsive_layout.dart';
import 'package:kuick_studio_export_flutter/state/pages/staff_list/staff_list_bloc.dart';
import 'package:qlib/qlib.dart';

import 'mobile/staff_list_mobile.dart';
import 'tablet/staff_list_tablet.dart';
import 'desktop/staff_list_desktop.dart';

class StaffList extends StatelessWidget {
  const StaffList({super.key});

  @override
  Widget build(BuildContext context) {
    return QBlocProvider<StaffListBloc>(
      create: (context) => StaffListBloc(),
      child: ResponsiveLayout(
        mobile: (_) => const StaffListMobile(),
        tablet: (_) => const StaffListTablet(),
        desktop: (_) => const StaffListDesktop(),
      ),
    );
  }
}

