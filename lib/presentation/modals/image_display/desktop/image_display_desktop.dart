import 'package:flutter/widgets.dart' hide FormState;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:qlib/qlib.dart';
import 'image_display_scene.dart';
import 'package:kuick_studio_export_flutter/state/modals/image_display/image_display_bloc.dart';

class ImageDisplayDesktop extends StatelessWidget {
  const ImageDisplayDesktop({super.key});

  @override
  Widget build(BuildContext context) {
    return QBlocSelector<ImageDisplayBloc, ImageDisplayState, Scene>(
      selector: (state) => state.currentScene,
      builder: (context, currentScene) {
        switch (currentScene) {
          case Scene.imageDisplayScene:
            return const ImageDisplaySceneDesktop();
          default:
            return const ImageDisplaySceneDesktop();
        }
      },
    );
  }
}
