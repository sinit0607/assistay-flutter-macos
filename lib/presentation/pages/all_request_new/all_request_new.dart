import 'package:flutter/widgets.dart';
import 'package:kuick_studio_export_flutter/presentation/utils/responsive_layout.dart';
import 'package:kuick_studio_export_flutter/state/pages/all_request_new/all_request_new_bloc.dart';
import 'package:qlib/qlib.dart';

import 'mobile/all_request_new_mobile.dart';
import 'tablet/all_request_new_tablet.dart';
import 'desktop/all_request_new_desktop.dart';

class AllRequestNew extends StatelessWidget {
  const AllRequestNew({super.key});

  @override
  Widget build(BuildContext context) {
    return QBlocProvider<AllRequestNewBloc>(
      create: (context) => AllRequestNewBloc(),
      child: ResponsiveLayout(
        mobile: (_) => const AllRequestNewMobile(),
        tablet: (_) => const AllRequestNewTablet(),
        desktop: (_) => const AllRequestNewDesktop(),
      ),
    );
  }
}

