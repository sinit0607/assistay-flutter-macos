part of 'secondary_button_bloc.dart';

    enum Scene {
        secondaryButtonScene,
    }


class SecondaryButtonState extends Equatable {
        final Scene currentScene;

    const SecondaryButtonState({
        required this.currentScene,
    });

    factory SecondaryButtonState.initial() => SecondaryButtonState(
        currentScene: Scene.secondaryButtonScene,
    );

    SecondaryButtonState copyWith({
        Scene? currentScene,
    }) {
    return SecondaryButtonState(
        currentScene: currentScene ?? this.currentScene,
    );
    }

@override
List<Object?> get props => [
    currentScene,
];
}
