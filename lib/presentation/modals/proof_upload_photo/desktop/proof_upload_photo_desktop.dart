import 'package:flutter/widgets.dart' hide FormState;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:qlib/qlib.dart';
import 'proof_upload_photo_scene.dart';
import 'package:kuick_studio_export_flutter/state/modals/proof_upload_photo/proof_upload_photo_bloc.dart';

class ProofUploadPhotoDesktop extends StatelessWidget {
  const ProofUploadPhotoDesktop({super.key});

  @override
  Widget build(BuildContext context) {
    return QBlocSelector<ProofUploadPhotoBloc, ProofUploadPhotoState, Scene>(
      selector: (state) => state.currentScene,
      builder: (context, currentScene) {
        switch (currentScene) {
          case Scene.proofUploadPhotoScene:
            return const ProofUploadPhotoSceneDesktop();
          default:
            return const ProofUploadPhotoSceneDesktop();
        }
      },
    );
  }
}
