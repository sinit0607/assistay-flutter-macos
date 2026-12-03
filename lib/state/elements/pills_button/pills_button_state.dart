part of 'pills_button_bloc.dart';

    enum Scene {
        pillsButtonScene,
    }


class PillsButtonState extends Equatable {
        final Scene currentScene;
        final String pillsButton;

    const PillsButtonState({
        required this.currentScene,
        required this.pillsButton,
    });

    factory PillsButtonState.initial() => PillsButtonState(
        currentScene: Scene.pillsButtonScene,
        pillsButton: '',
    );

    PillsButtonState copyWith({
        Scene? currentScene,
        String? pillsButton,
    }) {
    return PillsButtonState(
        currentScene: currentScene ?? this.currentScene,
        pillsButton: pillsButton ?? this.pillsButton,
    );
    }

@override
List<Object?> get props => [
    currentScene,
    pillsButton,
];
}
