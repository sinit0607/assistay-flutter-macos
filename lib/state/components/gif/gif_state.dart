part of 'gif_bloc.dart';

    enum Scene {
        gifScene,
    }


class GifState extends Equatable {
        final Scene currentScene;

    const GifState({
        required this.currentScene,
    });

    factory GifState.initial() => GifState(
        currentScene: Scene.gifScene,
    );

    GifState copyWith({
        Scene? currentScene,
    }) {
    return GifState(
        currentScene: currentScene ?? this.currentScene,
    );
    }

@override
List<Object?> get props => [
    currentScene,
];
}
