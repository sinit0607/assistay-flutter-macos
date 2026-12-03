part of 'nav_bar_bloc.dart';

    enum Scene {
        navBarScene,
    }


class NavBarState extends Equatable {
        final Scene currentScene;

    const NavBarState({
        required this.currentScene,
    });

    factory NavBarState.initial() => NavBarState(
        currentScene: Scene.navBarScene,
    );

    NavBarState copyWith({
        Scene? currentScene,
    }) {
    return NavBarState(
        currentScene: currentScene ?? this.currentScene,
    );
    }

@override
List<Object?> get props => [
    currentScene,
];
}
