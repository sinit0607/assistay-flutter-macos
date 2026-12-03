part of 'test2_bloc.dart';

    enum Scene {
        test2Scene,
    }


class Test2State extends Equatable {
        final Scene currentScene;

    const Test2State({
        required this.currentScene,
    });

    factory Test2State.initial() => Test2State(
        currentScene: Scene.test2Scene,
    );

    Test2State copyWith({
        Scene? currentScene,
    }) {
    return Test2State(
        currentScene: currentScene ?? this.currentScene,
    );
    }

@override
List<Object?> get props => [
    currentScene,
];
}
