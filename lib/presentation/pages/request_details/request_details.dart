import 'package:flutter/widgets.dart';
import 'package:kuick_studio_export_flutter/presentation/utils/responsive_layout.dart';
import 'package:kuick_studio_export_flutter/state/pages/request_details/request_details_bloc.dart';
import 'package:qlib/qlib.dart';

import 'mobile/request_details_mobile.dart';
import 'tablet/request_details_tablet.dart';
import 'desktop/request_details_desktop.dart';

class RequestDetails extends StatelessWidget {
  const RequestDetails({super.key});

  @override
  Widget build(BuildContext context) {
    return QBlocProvider<RequestDetailsBloc>(
      create: (context) => RequestDetailsBloc(),
      child: ResponsiveLayout(
        mobile: (_) => const RequestDetailsMobile(),
        tablet: (_) => const RequestDetailsTablet(),
        desktop: (_) => const RequestDetailsDesktop(),
      ),
    );
  }
}

