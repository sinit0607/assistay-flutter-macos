part of 'updates_bloc.dart';

    enum Scene {
        updatesScene,
    }


class UpdatesState extends Equatable {
        final Scene currentScene;

    const UpdatesState({
        required this.currentScene,
    });

    factory UpdatesState.initial() => UpdatesState(
        currentScene: Scene.updatesScene,
    );

    UpdatesState copyWith({
        Scene? currentScene,
    }) {
    return UpdatesState(
        currentScene: currentScene ?? this.currentScene,
    );
    }

@override
List<Object?> get props => [
    currentScene,
];
}
