import 'package:flutter/widgets.dart' hide FormState;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:qlib/qlib.dart';
import 'icon_card_scene.dart';
import 'package:kuick_studio_export_flutter/state/components/icon_card/icon_card_bloc.dart';

class IconCardDesktop extends StatelessWidget {
  const IconCardDesktop({super.key});

  @override
  Widget build(BuildContext context) {
    return QBlocSelector<IconCardBloc, IconCardState, Scene>(
      selector: (state) => state.currentScene,
      builder: (context, currentScene) {
        switch (currentScene) {
          case Scene.iconCardScene:
            return const IconCardSceneDesktop();
          default:
            return const IconCardSceneDesktop();
        }
      },
    );
  }
}
