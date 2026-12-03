part of 'proof_upload_bloc.dart';

    enum Scene {
        proofUploadScene,
    }


class ProofUploadState extends Equatable {
        final Scene currentScene;

    const ProofUploadState({
        required this.currentScene,
    });

    factory ProofUploadState.initial() => ProofUploadState(
        currentScene: Scene.proofUploadScene,
    );

    ProofUploadState copyWith({
        Scene? currentScene,
    }) {
    return ProofUploadState(
        currentScene: currentScene ?? this.currentScene,
    );
    }

@override
List<Object?> get props => [
    currentScene,
];
}
