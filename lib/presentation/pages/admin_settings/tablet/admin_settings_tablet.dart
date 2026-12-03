import 'package:flutter/widgets.dart' hide FormState;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:qlib/qlib.dart';
import 'admin_settings_scene.dart';
import 'package:kuick_studio_export_flutter/state/pages/admin_settings/admin_settings_bloc.dart';

class AdminSettingsTablet extends StatelessWidget {
  const AdminSettingsTablet({super.key});

  @override
  Widget build(BuildContext context) {
    return QBlocSelector<AdminSettingsBloc, AdminSettingsState, Scene>(
      selector: (state) => state.currentScene,
      builder: (context, currentScene) {
        switch (currentScene) {
          case Scene.adminSettingsScene:
            return const AdminSettingsSceneTablet();
          default:
            return const AdminSettingsSceneTablet();
        }
      },
    );
  }
}
