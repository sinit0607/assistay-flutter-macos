import 'package:flutter/widgets.dart';
import 'package:kuick_studio_export_flutter/presentation/utils/responsive_layout.dart';
import 'package:kuick_studio_export_flutter/state/modals/request_detail_bs/request_detail_bs_bloc.dart';
import 'package:qlib/qlib.dart';

import 'mobile/request_detail_bs_mobile.dart';
import 'tablet/request_detail_bs_tablet.dart';
import 'desktop/request_detail_bs_desktop.dart';

class RequestDetailBS extends StatelessWidget {
  const RequestDetailBS({super.key});

  @override
  Widget build(BuildContext context) {
    return QBlocProvider<RequestDetailBSBloc>(
      create: (context) => RequestDetailBSBloc(),
      child: ResponsiveLayout(
        mobile: (_) => const RequestDetailBSMobile(),
        tablet: (_) => const RequestDetailBSTablet(),
        desktop: (_) => const RequestDetailBSDesktop(),
      ),
    );
  }
}

