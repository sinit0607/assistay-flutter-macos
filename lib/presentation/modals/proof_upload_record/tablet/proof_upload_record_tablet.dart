import 'package:flutter/widgets.dart' hide FormState;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:qlib/qlib.dart';
import 'proof_upload_record_scene.dart';
import 'package:kuick_studio_export_flutter/state/modals/proof_upload_record/proof_upload_record_bloc.dart';

class ProofUploadRecordTablet extends StatelessWidget {
  const ProofUploadRecordTablet({super.key});

  @override
  Widget build(BuildContext context) {
    return QBlocSelector<ProofUploadRecordBloc, ProofUploadRecordState, Scene>(
      selector: (state) => state.currentScene,
      builder: (context, currentScene) {
        switch (currentScene) {
          case Scene.proofUploadRecordScene:
            return const ProofUploadRecordSceneTablet();
          default:
            return const ProofUploadRecordSceneTablet();
        }
      },
    );
  }
}
