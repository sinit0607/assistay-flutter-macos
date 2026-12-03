part of 'accepted_bloc.dart';

    enum Scene {
        acceptedScene,
    }


class AcceptedState extends Equatable {
        final Scene currentScene;

    const AcceptedState({
        required this.currentScene,
    });

    factory AcceptedState.initial() => AcceptedState(
        currentScene: Scene.acceptedScene,
    );

    AcceptedState copyWith({
        Scene? currentScene,
    }) {
    return AcceptedState(
        currentScene: currentScene ?? this.currentScene,
    );
    }

@override
List<Object?> get props => [
    currentScene,
];
}
