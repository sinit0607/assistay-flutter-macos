part of 'loader_button_bloc.dart';

    enum Scene {
        loaderButtonScene,
    }


class LoaderButtonState extends Equatable {
        final Scene currentScene;

    const LoaderButtonState({
        required this.currentScene,
    });

    factory LoaderButtonState.initial() => LoaderButtonState(
        currentScene: Scene.loaderButtonScene,
    );

    LoaderButtonState copyWith({
        Scene? currentScene,
    }) {
    return LoaderButtonState(
        currentScene: currentScene ?? this.currentScene,
    );
    }

@override
List<Object?> get props => [
    currentScene,
];
}
