import 'package:flutter/widgets.dart';
import 'package:kuick_studio_export_flutter/presentation/utils/responsive_layout.dart';
import 'package:kuick_studio_export_flutter/state/modals/all_requests/all_requests_bloc.dart';
import 'package:qlib/qlib.dart';

import 'mobile/all_requests_mobile.dart';
import 'tablet/all_requests_tablet.dart';
import 'desktop/all_requests_desktop.dart';

class AllRequests extends StatelessWidget {
  const AllRequests({super.key});

  @override
  Widget build(BuildContext context) {
    return QBlocProvider<AllRequestsBloc>(
      create: (context) => AllRequestsBloc(),
      child: ResponsiveLayout(
        mobile: (_) => const AllRequestsMobile(),
        tablet: (_) => const AllRequestsTablet(),
        desktop: (_) => const AllRequestsDesktop(),
      ),
    );
  }
}

