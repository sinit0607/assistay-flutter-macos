part of 'all_request_new_bloc.dart';

    enum Scene {
        allRequestNewScene,
    }


class AllRequestNewState extends Equatable {
        final Scene currentScene;

    const AllRequestNewState({
        required this.currentScene,
    });

    factory AllRequestNewState.initial() => AllRequestNewState(
        currentScene: Scene.allRequestNewScene,
    );

    AllRequestNewState copyWith({
        Scene? currentScene,
    }) {
    return AllRequestNewState(
        currentScene: currentScene ?? this.currentScene,
    );
    }

@override
List<Object?> get props => [
    currentScene,
];
}
