part of 'loading_with_dots_bloc.dart';

    enum Scene {
        loadingWithDotsScene,
    }


class LoadingWithDotsState extends Equatable {
        final Scene currentScene;

    const LoadingWithDotsState({
        required this.currentScene,
    });

    factory LoadingWithDotsState.initial() => LoadingWithDotsState(
        currentScene: Scene.loadingWithDotsScene,
    );

    LoadingWithDotsState copyWith({
        Scene? currentScene,
    }) {
    return LoadingWithDotsState(
        currentScene: currentScene ?? this.currentScene,
    );
    }

@override
List<Object?> get props => [
    currentScene,
];
}
