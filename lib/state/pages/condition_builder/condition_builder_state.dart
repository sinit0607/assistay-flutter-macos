part of 'condition_builder_bloc.dart';

    enum Scene {
        conditionBuilderScene,
    }


class ConditionBuilderState extends Equatable {
        final Scene currentScene;

    const ConditionBuilderState({
        required this.currentScene,
    });

    factory ConditionBuilderState.initial() => ConditionBuilderState(
        currentScene: Scene.conditionBuilderScene,
    );

    ConditionBuilderState copyWith({
        Scene? currentScene,
    }) {
    return ConditionBuilderState(
        currentScene: currentScene ?? this.currentScene,
    );
    }

@override
List<Object?> get props => [
    currentScene,
];
}
