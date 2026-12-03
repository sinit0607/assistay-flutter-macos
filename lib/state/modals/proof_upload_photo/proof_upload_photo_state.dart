part of 'proof_upload_photo_bloc.dart';

    enum Scene {
        proofUploadPhotoScene,
    }


class ProofUploadPhotoState extends Equatable {
        final Scene currentScene;

    const ProofUploadPhotoState({
        required this.currentScene,
    });

    factory ProofUploadPhotoState.initial() => ProofUploadPhotoState(
        currentScene: Scene.proofUploadPhotoScene,
    );

    ProofUploadPhotoState copyWith({
        Scene? currentScene,
    }) {
    return ProofUploadPhotoState(
        currentScene: currentScene ?? this.currentScene,
    );
    }

@override
List<Object?> get props => [
    currentScene,
];
}
