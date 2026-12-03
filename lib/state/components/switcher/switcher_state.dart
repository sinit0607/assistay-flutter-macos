part of 'switcher_bloc.dart';

    enum Scene {
        switcherScene,
    }


class SwitcherState extends Equatable {
        final Scene currentScene;

    const SwitcherState({
        required this.currentScene,
    });

    factory SwitcherState.initial() => SwitcherState(
        currentScene: Scene.switcherScene,
    );

    SwitcherState copyWith({
        Scene? currentScene,
    }) {
    return SwitcherState(
        currentScene: currentScene ?? this.currentScene,
    );
    }

@override
List<Object?> get props => [
    currentScene,
];
}
