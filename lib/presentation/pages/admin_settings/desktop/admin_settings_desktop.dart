import 'package:flutter/widgets.dart' hide FormState;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:qlib/qlib.dart';
import 'admin_settings_scene.dart';
import 'package:kuick_studio_export_flutter/state/pages/admin_settings/admin_settings_bloc.dart';

class AdminSettingsDesktop extends StatelessWidget {
  const AdminSettingsDesktop({super.key});

  @override
  Widget build(BuildContext context) {
    return QBlocSelector<AdminSettingsBloc, AdminSettingsState, Scene>(
      selector: (state) => state.currentScene,
      builder: (context, currentScene) {
        switch (currentScene) {
          case Scene.adminSettingsScene:
            return const AdminSettingsSceneDesktop();
          default:
            return const AdminSettingsSceneDesktop();
        }
      },
    );
  }
}
