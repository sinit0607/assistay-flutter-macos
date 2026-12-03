part of 'proof_card_audio_bloc.dart';

    enum Scene {
        proofCardAudioScene,
    }


class ProofCardAudioState extends Equatable {
        final Scene currentScene;

    const ProofCardAudioState({
        required this.currentScene,
    });

    factory ProofCardAudioState.initial() => ProofCardAudioState(
        currentScene: Scene.proofCardAudioScene,
    );

    ProofCardAudioState copyWith({
        Scene? currentScene,
    }) {
    return ProofCardAudioState(
        currentScene: currentScene ?? this.currentScene,
    );
    }

@override
List<Object?> get props => [
    currentScene,
];
}
