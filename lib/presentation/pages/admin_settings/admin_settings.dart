import 'package:flutter/widgets.dart';
import 'package:kuick_studio_export_flutter/presentation/utils/responsive_layout.dart';
import 'package:kuick_studio_export_flutter/state/pages/admin_settings/admin_settings_bloc.dart';
import 'package:qlib/qlib.dart';

import 'mobile/admin_settings_mobile.dart';
import 'tablet/admin_settings_tablet.dart';
import 'desktop/admin_settings_desktop.dart';

class AdminSettings extends StatelessWidget {
  const AdminSettings({super.key});

  @override
  Widget build(BuildContext context) {
    return QBlocProvider<AdminSettingsBloc>(
      create: (context) => AdminSettingsBloc(),
      child: ResponsiveLayout(
        mobile: (_) => const AdminSettingsMobile(),
        tablet: (_) => const AdminSettingsTablet(),
        desktop: (_) => const AdminSettingsDesktop(),
      ),
    );
  }
}

