import 'package:flutter/widgets.dart' hide FormState;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:qlib/qlib.dart';
import 'gif_scene.dart';
import 'package:kuick_studio_export_flutter/state/components/gif/gif_bloc.dart';

class GifMobile extends StatelessWidget {
  const GifMobile({super.key});

  @override
  Widget build(BuildContext context) {
    return QBlocSelector<GifBloc, GifState, Scene>(
      selector: (state) => state.currentScene,
      builder: (context, currentScene) {
        switch (currentScene) {
          case Scene.gifScene:
            return const GifSceneMobile();
          default:
            return const GifSceneMobile();
        }
      },
    );
  }
}
