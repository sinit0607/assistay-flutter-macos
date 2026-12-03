part of 'proof_card_video_bloc.dart';

    enum Scene {
        proofCardScene,
    }


class ProofCardVideoState extends Equatable {
        final Scene currentScene;

    const ProofCardVideoState({
        required this.currentScene,
    });

    factory ProofCardVideoState.initial() => ProofCardVideoState(
        currentScene: Scene.proofCardScene,
    );

    ProofCardVideoState copyWith({
        Scene? currentScene,
    }) {
    return ProofCardVideoState(
        currentScene: currentScene ?? this.currentScene,
    );
    }

@override
List<Object?> get props => [
    currentScene,
];
}
