part of 'cancel_step_bloc.dart';

    enum Scene {
        cancelStepScene,
    }


class CancelStepState extends Equatable {
        final Scene currentScene;

    const CancelStepState({
        required this.currentScene,
    });

    factory CancelStepState.initial() => CancelStepState(
        currentScene: Scene.cancelStepScene,
    );

    CancelStepState copyWith({
        Scene? currentScene,
    }) {
    return CancelStepState(
        currentScene: currentScene ?? this.currentScene,
    );
    }

@override
List<Object?> get props => [
    currentScene,
];
}
