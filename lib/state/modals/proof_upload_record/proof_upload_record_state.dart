part of 'proof_upload_record_bloc.dart';

    enum Scene {
        proofUploadRecordScene,
    }


class ProofUploadRecordState extends Equatable {
        final Scene currentScene;

    const ProofUploadRecordState({
        required this.currentScene,
    });

    factory ProofUploadRecordState.initial() => ProofUploadRecordState(
        currentScene: Scene.proofUploadRecordScene,
    );

    ProofUploadRecordState copyWith({
        Scene? currentScene,
    }) {
    return ProofUploadRecordState(
        currentScene: currentScene ?? this.currentScene,
    );
    }

@override
List<Object?> get props => [
    currentScene,
];
}
