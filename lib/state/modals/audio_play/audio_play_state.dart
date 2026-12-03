part of 'audio_play_bloc.dart';

    enum Scene {
        audioPlayScene,
    }


class AudioPlayState extends Equatable {
        final Scene currentScene;
        final String url;
        final String audioFileName;

    const AudioPlayState({
        required this.currentScene,
        required this.url,
        required this.audioFileName,
    });

    factory AudioPlayState.initial() => AudioPlayState(
        currentScene: Scene.audioPlayScene,
        url: '',
        audioFileName: '',
    );

    AudioPlayState copyWith({
        Scene? currentScene,
        String? url,
        String? audioFileName,
    }) {
    return AudioPlayState(
        currentScene: currentScene ?? this.currentScene,
        url: url ?? this.url,
        audioFileName: audioFileName ?? this.audioFileName,
    );
    }

@override
List<Object?> get props => [
    currentScene,
    url,
    audioFileName,
];
}
