import 'package:flutter/widgets.dart' hide FormState;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:qlib/qlib.dart';
import 'audio_play_scene.dart';
import 'package:kuick_studio_export_flutter/state/modals/audio_play/audio_play_bloc.dart';

class AudioPlayDesktop extends StatelessWidget {
  const AudioPlayDesktop({super.key});

  @override
  Widget build(BuildContext context) {
    return QBlocSelector<AudioPlayBloc, AudioPlayState, Scene>(
      selector: (state) => state.currentScene,
      builder: (context, currentScene) {
        switch (currentScene) {
          case Scene.audioPlayScene:
            return const AudioPlaySceneDesktop();
          default:
            return const AudioPlaySceneDesktop();
        }
      },
    );
  }
}
