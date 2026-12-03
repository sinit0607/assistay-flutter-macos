import 'package:flutter/widgets.dart';
import 'package:kuick_studio_export_flutter/presentation/utils/responsive_layout.dart';
import 'package:kuick_studio_export_flutter/state/pages/edit_service/edit_service_bloc.dart';
import 'package:qlib/qlib.dart';

import 'mobile/edit_service_mobile.dart';
import 'tablet/edit_service_tablet.dart';
import 'desktop/edit_service_desktop.dart';

class EditService extends StatelessWidget {
  const EditService({super.key});

  @override
  Widget build(BuildContext context) {
    return QBlocProvider<EditServiceBloc>(
      create: (context) => EditServiceBloc(),
      child: ResponsiveLayout(
        mobile: (_) => const EditServiceMobile(),
        tablet: (_) => const EditServiceTablet(),
        desktop: (_) => const EditServiceDesktop(),
      ),
    );
  }
}

