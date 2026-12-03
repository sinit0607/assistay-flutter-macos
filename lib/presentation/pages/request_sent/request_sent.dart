import 'package:flutter/widgets.dart';
import 'package:kuick_studio_export_flutter/presentation/utils/responsive_layout.dart';
import 'package:kuick_studio_export_flutter/state/pages/request_sent/request_sent_bloc.dart';
import 'package:qlib/qlib.dart';

import 'mobile/request_sent_mobile.dart';
import 'tablet/request_sent_tablet.dart';
import 'desktop/request_sent_desktop.dart';

class RequestSent extends StatelessWidget {
  const RequestSent({super.key});

  @override
  Widget build(BuildContext context) {
    return QBlocProvider<RequestSentBloc>(
      create: (context) => RequestSentBloc(),
      child: ResponsiveLayout(
        mobile: (_) => const RequestSentMobile(),
        tablet: (_) => const RequestSentTablet(),
        desktop: (_) => const RequestSentDesktop(),
      ),
    );
  }
}

