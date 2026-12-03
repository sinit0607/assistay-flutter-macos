part of 'icon_card2_bloc.dart';

    enum Scene {
        iconCard2Scene,
    }


class IconCard2State extends Equatable {
        final Scene currentScene;

    const IconCard2State({
        required this.currentScene,
    });

    factory IconCard2State.initial() => IconCard2State(
        currentScene: Scene.iconCard2Scene,
    );

    IconCard2State copyWith({
        Scene? currentScene,
    }) {
    return IconCard2State(
        currentScene: currentScene ?? this.currentScene,
    );
    }

@override
List<Object?> get props => [
    currentScene,
];
}
