part of 'servives_list_bloc.dart';

    enum Scene {
        servivesListScene,
    }


class ServivesListState extends Equatable {
        final Scene currentScene;

    const ServivesListState({
        required this.currentScene,
    });

    factory ServivesListState.initial() => ServivesListState(
        currentScene: Scene.servivesListScene,
    );

    ServivesListState copyWith({
        Scene? currentScene,
    }) {
    return ServivesListState(
        currentScene: currentScene ?? this.currentScene,
    );
    }

@override
List<Object?> get props => [
    currentScene,
];
}
