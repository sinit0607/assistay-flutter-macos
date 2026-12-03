import 'package:flutter/widgets.dart';
import 'package:kuick_studio_export_flutter/presentation/utils/responsive_layout.dart';
import 'package:kuick_studio_export_flutter/state/pages/add_service/add_service_bloc.dart';
import 'package:qlib/qlib.dart';

import 'mobile/add_service_mobile.dart';
import 'tablet/add_service_tablet.dart';
import 'desktop/add_service_desktop.dart';

class AddService extends StatelessWidget {
  const AddService({super.key});

  @override
  Widget build(BuildContext context) {
    return QBlocProvider<AddServiceBloc>(
      create: (context) => AddServiceBloc(),
      child: ResponsiveLayout(
        mobile: (_) => const AddServiceMobile(),
        tablet: (_) => const AddServiceTablet(),
        desktop: (_) => const AddServiceDesktop(),
      ),
    );
  }
}

