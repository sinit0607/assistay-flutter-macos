import 'package:flutter/widgets.dart';
import 'package:kuick_studio_export_flutter/presentation/utils/responsive_layout.dart';
import 'package:kuick_studio_export_flutter/state/pages/all_request_page/all_request_page_bloc.dart';
import 'package:qlib/qlib.dart';

import 'mobile/all_request_page_mobile.dart';
import 'tablet/all_request_page_tablet.dart';
import 'desktop/all_request_page_desktop.dart';

class AllRequestPage extends StatelessWidget {
  const AllRequestPage({super.key});

  @override
  Widget build(BuildContext context) {
    return QBlocProvider<AllRequestPageBloc>(
      create: (context) => AllRequestPageBloc(),
      child: ResponsiveLayout(
        mobile: (_) => const AllRequestPageMobile(),
        tablet: (_) => const AllRequestPageTablet(),
        desktop: (_) => const AllRequestPageDesktop(),
      ),
    );
  }
}

