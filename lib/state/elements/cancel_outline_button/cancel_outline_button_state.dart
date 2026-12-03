part of 'cancel_outline_button_bloc.dart';

    enum Scene {
        cancelOutlineButtonScene,
    }


class CancelOutlineButtonState extends Equatable {
        final Scene currentScene;

    const CancelOutlineButtonState({
        required this.currentScene,
    });

    factory CancelOutlineButtonState.initial() => CancelOutlineButtonState(
        currentScene: Scene.cancelOutlineButtonScene,
    );

    CancelOutlineButtonState copyWith({
        Scene? currentScene,
    }) {
    return CancelOutlineButtonState(
        currentScene: currentScene ?? this.currentScene,
    );
    }

@override
List<Object?> get props => [
    currentScene,
];
}
