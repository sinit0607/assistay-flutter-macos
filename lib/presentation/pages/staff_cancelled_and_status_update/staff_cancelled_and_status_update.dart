import 'package:flutter/widgets.dart';
import 'package:kuick_studio_export_flutter/presentation/utils/responsive_layout.dart';
import 'package:kuick_studio_export_flutter/state/pages/staff_cancelled_and_status_update/staff_cancelled_and_status_update_bloc.dart';
import 'package:qlib/qlib.dart';

import 'mobile/staff_cancelled_and_status_update_mobile.dart';
import 'tablet/staff_cancelled_and_status_update_tablet.dart';
import 'desktop/staff_cancelled_and_status_update_desktop.dart';

class StaffCancelledAndStatusUpdate extends StatelessWidget {
  const StaffCancelledAndStatusUpdate({super.key});

  @override
  Widget build(BuildContext context) {
    return QBlocProvider<StaffCancelledAndStatusUpdateBloc>(
      create: (context) => StaffCancelledAndStatusUpdateBloc(),
      child: ResponsiveLayout(
        mobile: (_) => const StaffCancelledAndStatusUpdateMobile(),
        tablet: (_) => const StaffCancelledAndStatusUpdateTablet(),
        desktop: (_) => const StaffCancelledAndStatusUpdateDesktop(),
      ),
    );
  }
}

