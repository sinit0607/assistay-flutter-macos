part of 'tan_new_demo_bloc.dart';

    enum Scene {
        tanNewDemoScene,
    }


class TanNewDemoState extends Equatable {
        final Scene currentScene;

    const TanNewDemoState({
        required this.currentScene,
    });

    factory TanNewDemoState.initial() => TanNewDemoState(
        currentScene: Scene.tanNewDemoScene,
    );

    TanNewDemoState copyWith({
        Scene? currentScene,
    }) {
    return TanNewDemoState(
        currentScene: currentScene ?? this.currentScene,
    );
    }

@override
List<Object?> get props => [
    currentScene,
];
}
