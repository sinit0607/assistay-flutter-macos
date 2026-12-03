import 'package:flutter/widgets.dart';
import 'package:kuick_studio_export_flutter/presentation/utils/responsive_layout.dart';
import 'package:kuick_studio_export_flutter/state/modals/detail_staff/detail_staff_bloc.dart';
import 'package:qlib/qlib.dart';

import 'mobile/detail_staff_mobile.dart';
import 'tablet/detail_staff_tablet.dart';
import 'desktop/detail_staff_desktop.dart';

class DetailStaff extends StatelessWidget {
  const DetailStaff({super.key});

  @override
  Widget build(BuildContext context) {
    return QBlocProvider<DetailStaffBloc>(
      create: (context) => DetailStaffBloc(),
      child: ResponsiveLayout(
        mobile: (_) => const DetailStaffMobile(),
        tablet: (_) => const DetailStaffTablet(),
        desktop: (_) => const DetailStaffDesktop(),
      ),
    );
  }
}

