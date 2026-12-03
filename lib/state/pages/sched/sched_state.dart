part of 'sched_bloc.dart';

    enum Scene {
        schedScene,
    }


class SchedState extends Equatable {
        final Scene currentScene;

    const SchedState({
        required this.currentScene,
    });

    factory SchedState.initial() => SchedState(
        currentScene: Scene.schedScene,
    );

    SchedState copyWith({
        Scene? currentScene,
    }) {
    return SchedState(
        currentScene: currentScene ?? this.currentScene,
    );
    }

@override
List<Object?> get props => [
    currentScene,
];
}
