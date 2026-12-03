import 'package:flutter/widgets.dart';
import 'package:kuick_studio_export_flutter/presentation/utils/responsive_layout.dart';
import 'package:kuick_studio_export_flutter/state/pages/staff_request_pending/staff_request_pending_bloc.dart';
import 'package:qlib/qlib.dart';

import 'mobile/staff_request_pending_mobile.dart';
import 'tablet/staff_request_pending_tablet.dart';
import 'desktop/staff_request_pending_desktop.dart';

class StaffRequestPending extends StatelessWidget {
  const StaffRequestPending({super.key});

  @override
  Widget build(BuildContext context) {
    return QBlocProvider<StaffRequestPendingBloc>(
      create: (context) => StaffRequestPendingBloc(),
      child: ResponsiveLayout(
        mobile: (_) => const StaffRequestPendingMobile(),
        tablet: (_) => const StaffRequestPendingTablet(),
        desktop: (_) => const StaffRequestPendingDesktop(),
      ),
    );
  }
}

