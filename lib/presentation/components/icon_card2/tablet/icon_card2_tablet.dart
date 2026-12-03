import 'package:flutter/widgets.dart' hide FormState;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:qlib/qlib.dart';
import 'icon_card2_scene.dart';
import 'package:kuick_studio_export_flutter/state/components/icon_card2/icon_card2_bloc.dart';

class IconCard2Tablet extends StatelessWidget {
  const IconCard2Tablet({super.key});

  @override
  Widget build(BuildContext context) {
    return QBlocSelector<IconCard2Bloc, IconCard2State, Scene>(
      selector: (state) => state.currentScene,
      builder: (context, currentScene) {
        switch (currentScene) {
          case Scene.iconCard2Scene:
            return const IconCard2SceneTablet();
          default:
            return const IconCard2SceneTablet();
        }
      },
    );
  }
}
