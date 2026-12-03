import 'package:flutter/widgets.dart';
import 'package:kuick_studio_export_flutter/presentation/utils/responsive_layout.dart';
import 'package:kuick_studio_export_flutter/state/components/staff_request/staff_request_bloc.dart';
import 'mobile/staff_request_mobile.dart';
import 'tablet/staff_request_tablet.dart';
import 'desktop/staff_request_desktop.dart';
import 'package:qlib/qlib.dart';

class StaffRequest extends StatelessWidget {
  const StaffRequest({super.key});

  @override
  Widget build(BuildContext context) {
    return QBlocProvider<StaffRequestBloc>(
      create: (context) => StaffRequestBloc(),
      child: ResponsiveLayout(
        mobile: (_) => StaffRequestMobile(),
        tablet: (_) => StaffRequestTablet(),
        desktop: (_) => StaffRequestDesktop(),
      ),
    );
  }
}

