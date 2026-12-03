part of 'icon_card_bloc.dart';

    enum Scene {
        iconCardScene,
    }


class IconCardState extends Equatable {
        final Scene currentScene;

    const IconCardState({
        required this.currentScene,
    });

    factory IconCardState.initial() => IconCardState(
        currentScene: Scene.iconCardScene,
    );

    IconCardState copyWith({
        Scene? currentScene,
    }) {
    return IconCardState(
        currentScene: currentScene ?? this.currentScene,
    );
    }

@override
List<Object?> get props => [
    currentScene,
];
}
