import 'package:flutter/widgets.dart' hide FormState;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:qlib/qlib.dart';
import 'proof_card_audio_scene.dart';
import 'package:kuick_studio_export_flutter/state/components/proof_card_audio/proof_card_audio_bloc.dart';

class ProofCardAudioDesktop extends StatelessWidget {
  const ProofCardAudioDesktop({super.key});

  @override
  Widget build(BuildContext context) {
    return QBlocSelector<ProofCardAudioBloc, ProofCardAudioState, Scene>(
      selector: (state) => state.currentScene,
      builder: (context, currentScene) {
        switch (currentScene) {
          case Scene.proofCardAudioScene:
            return const ProofCardAudioSceneDesktop();
          default:
            return const ProofCardAudioSceneDesktop();
        }
      },
    );
  }
}
