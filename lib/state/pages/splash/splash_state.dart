part of 'splash_bloc.dart';

    enum Scene {
        splashScene,
    }


class SplashState extends Equatable {
        final Scene currentScene;

    const SplashState({
        required this.currentScene,
    });

    factory SplashState.initial() => SplashState(
        currentScene: Scene.splashScene,
    );

    SplashState copyWith({
        Scene? currentScene,
    }) {
    return SplashState(
        currentScene: currentScene ?? this.currentScene,
    );
    }

@override
List<Object?> get props => [
    currentScene,
];
}
