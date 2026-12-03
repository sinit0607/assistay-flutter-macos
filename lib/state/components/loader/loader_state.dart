part of 'loader_bloc.dart';

    enum Scene {
        loaderScene,
    }


class LoaderState extends Equatable {
        final Scene currentScene;

    const LoaderState({
        required this.currentScene,
    });

    factory LoaderState.initial() => LoaderState(
        currentScene: Scene.loaderScene,
    );

    LoaderState copyWith({
        Scene? currentScene,
    }) {
    return LoaderState(
        currentScene: currentScene ?? this.currentScene,
    );
    }

@override
List<Object?> get props => [
    currentScene,
];
}
