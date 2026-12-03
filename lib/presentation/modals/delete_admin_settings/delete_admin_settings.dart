import 'package:flutter/widgets.dart';
import 'package:kuick_studio_export_flutter/presentation/utils/responsive_layout.dart';
import 'package:kuick_studio_export_flutter/state/modals/delete_admin_settings/delete_admin_settings_bloc.dart';
import 'package:qlib/qlib.dart';

import 'mobile/delete_admin_settings_mobile.dart';
import 'tablet/delete_admin_settings_tablet.dart';
import 'desktop/delete_admin_settings_desktop.dart';

class DeleteAdminSettings extends StatelessWidget {
  const DeleteAdminSettings({super.key});

  @override
  Widget build(BuildContext context) {
    return QBlocProvider<DeleteAdminSettingsBloc>(
      create: (context) => DeleteAdminSettingsBloc(),
      child: ResponsiveLayout(
        mobile: (_) => const DeleteAdminSettingsMobile(),
        tablet: (_) => const DeleteAdminSettingsTablet(),
        desktop: (_) => const DeleteAdminSettingsDesktop(),
      ),
    );
  }
}

