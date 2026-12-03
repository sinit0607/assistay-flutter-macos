import 'package:flutter/widgets.dart' hide FormState;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:qlib/qlib.dart';
import 'delete_admin_settings_scene.dart';
import 'package:kuick_studio_export_flutter/state/modals/delete_admin_settings/delete_admin_settings_bloc.dart';

class DeleteAdminSettingsDesktop extends StatelessWidget {
  const DeleteAdminSettingsDesktop({super.key});

  @override
  Widget build(BuildContext context) {
    return QBlocSelector<DeleteAdminSettingsBloc, DeleteAdminSettingsState, Scene>(
      selector: (state) => state.currentScene,
      builder: (context, currentScene) {
        switch (currentScene) {
          case Scene.deleteAdminSettingsScene:
            return const DeleteAdminSettingsSceneDesktop();
          default:
            return const DeleteAdminSettingsSceneDesktop();
        }
      },
    );
  }
}
