part of 'test_bloc.dart';

    enum Scene {
        testScene,
    }


class TestState extends Equatable {
        final Scene currentScene;

    const TestState({
        required this.currentScene,
    });

    factory TestState.initial() => TestState(
        currentScene: Scene.testScene,
    );

    TestState copyWith({
        Scene? currentScene,
    }) {
    return TestState(
        currentScene: currentScene ?? this.currentScene,
    );
    }

@override
List<Object?> get props => [
    currentScene,
];
}
