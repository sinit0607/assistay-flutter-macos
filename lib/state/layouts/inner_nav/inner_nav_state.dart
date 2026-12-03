part of 'inner_nav_bloc.dart';

    enum Scene {
        innerNavScene,
    }


class InnerNavState extends Equatable {
        final Scene currentScene;

    const InnerNavState({
        required this.currentScene,
    });

    factory InnerNavState.initial() => InnerNavState(
        currentScene: Scene.innerNavScene,
    );

    InnerNavState copyWith({
        Scene? currentScene,
    }) {
    return InnerNavState(
        currentScene: currentScene ?? this.currentScene,
    );
    }

@override
List<Object?> get props => [
    currentScene,
];
}
