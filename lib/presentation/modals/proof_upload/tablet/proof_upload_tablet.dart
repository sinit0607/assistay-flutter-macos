import 'package:flutter/widgets.dart' hide FormState;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:qlib/qlib.dart';
import 'proof_upload_scene.dart';
import 'package:kuick_studio_export_flutter/state/modals/proof_upload/proof_upload_bloc.dart';

class ProofUploadTablet extends StatelessWidget {
  const ProofUploadTablet({super.key});

  @override
  Widget build(BuildContext context) {
    return QBlocSelector<ProofUploadBloc, ProofUploadState, Scene>(
      selector: (state) => state.currentScene,
      builder: (context, currentScene) {
        switch (currentScene) {
          case Scene.proofUploadScene:
            return const ProofUploadSceneTablet();
          default:
            return const ProofUploadSceneTablet();
        }
      },
    );
  }
}
