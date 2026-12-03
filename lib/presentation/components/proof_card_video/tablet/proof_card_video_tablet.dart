import 'package:flutter/widgets.dart' hide FormState;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:qlib/qlib.dart';
import 'proof_card_scene.dart';
import 'package:kuick_studio_export_flutter/state/components/proof_card_video/proof_card_video_bloc.dart';

class ProofCardVideoTablet extends StatelessWidget {
  const ProofCardVideoTablet({super.key});

  @override
  Widget build(BuildContext context) {
    return QBlocSelector<ProofCardVideoBloc, ProofCardVideoState, Scene>(
      selector: (state) => state.currentScene,
      builder: (context, currentScene) {
        switch (currentScene) {
          case Scene.proofCardScene:
            return const ProofCardSceneTablet();
          default:
            return const ProofCardSceneTablet();
        }
      },
    );
  }
}
