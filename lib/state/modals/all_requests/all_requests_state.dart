part of 'all_requests_bloc.dart';

    enum Scene {
        allRequestsScene,
    }


class AllRequestsState extends Equatable {
        final Scene currentScene;

    const AllRequestsState({
        required this.currentScene,
    });

    factory AllRequestsState.initial() => AllRequestsState(
        currentScene: Scene.allRequestsScene,
    );

    AllRequestsState copyWith({
        Scene? currentScene,
    }) {
    return AllRequestsState(
        currentScene: currentScene ?? this.currentScene,
    );
    }

@override
List<Object?> get props => [
    currentScene,
];
}
