import 'package:flutter/widgets.dart';
import 'package:kuick_studio_export_flutter/presentation/utils/responsive_layout.dart';
import 'package:kuick_studio_export_flutter/state/pages/new_request/new_request_bloc.dart';
import 'package:qlib/qlib.dart';

import 'mobile/new_request_mobile.dart';
import 'tablet/new_request_tablet.dart';
import 'desktop/new_request_desktop.dart';

class NewRequest extends StatelessWidget {
  const NewRequest({super.key});

  @override
  Widget build(BuildContext context) {
    return QBlocProvider<NewRequestBloc>(
      create: (context) => NewRequestBloc(),
      child: ResponsiveLayout(
        mobile: (_) => const NewRequestMobile(),
        tablet: (_) => const NewRequestTablet(),
        desktop: (_) => const NewRequestDesktop(),
      ),
    );
  }
}

