import 'package:flutter/widgets.dart' hide FormState;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:qlib/qlib.dart';
import 'proof_upload_scene.dart';
import 'package:kuick_studio_export_flutter/state/modals/proof_upload/proof_upload_bloc.dart';

class ProofUploadDesktop extends StatelessWidget {
  const ProofUploadDesktop({super.key});

  @override
  Widget build(BuildContext context) {
    return QBlocSelector<ProofUploadBloc, ProofUploadState, Scene>(
      selector: (state) => state.currentScene,
      builder: (context, currentScene) {
        switch (currentScene) {
          case Scene.proofUploadScene:
            return const ProofUploadSceneDesktop();
          default:
            return const ProofUploadSceneDesktop();
        }
      },
    );
  }
}
