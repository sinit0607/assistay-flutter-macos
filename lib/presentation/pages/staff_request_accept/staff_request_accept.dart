import 'package:flutter/widgets.dart';
import 'package:kuick_studio_export_flutter/presentation/utils/responsive_layout.dart';
import 'package:kuick_studio_export_flutter/state/pages/staff_request_accept/staff_request_accept_bloc.dart';
import 'package:qlib/qlib.dart';

import 'mobile/staff_request_accept_mobile.dart';
import 'tablet/staff_request_accept_tablet.dart';
import 'desktop/staff_request_accept_desktop.dart';

class StaffRequestAccept extends StatelessWidget {
  const StaffRequestAccept({super.key});

  @override
  Widget build(BuildContext context) {
    return QBlocProvider<StaffRequestAcceptBloc>(
      create: (context) => StaffRequestAcceptBloc(),
      child: ResponsiveLayout(
        mobile: (_) => const StaffRequestAcceptMobile(),
        tablet: (_) => const StaffRequestAcceptTablet(),
        desktop: (_) => const StaffRequestAcceptDesktop(),
      ),
    );
  }
}

