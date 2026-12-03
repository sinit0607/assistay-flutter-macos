import 'package:flutter/widgets.dart';
import 'package:kuick_studio_export_flutter/presentation/utils/responsive_layout.dart';
import 'package:kuick_studio_export_flutter/state/pages/request_page_new/request_page_new_bloc.dart';
import 'package:qlib/qlib.dart';

import 'mobile/request_page_new_mobile.dart';
import 'tablet/request_page_new_tablet.dart';
import 'desktop/request_page_new_desktop.dart';

class RequestPageNew extends StatelessWidget {
  const RequestPageNew({super.key});

  @override
  Widget build(BuildContext context) {
    return QBlocProvider<RequestPageNewBloc>(
      create: (context) => RequestPageNewBloc(),
      child: ResponsiveLayout(
        mobile: (_) => const RequestPageNewMobile(),
        tablet: (_) => const RequestPageNewTablet(),
        desktop: (_) => const RequestPageNewDesktop(),
      ),
    );
  }
}

