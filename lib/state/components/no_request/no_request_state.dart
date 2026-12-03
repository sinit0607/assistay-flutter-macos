part of 'no_request_bloc.dart';

    enum Scene {
        noRequestScene,
    }


class NoRequestState extends Equatable {
        final Scene currentScene;

    const NoRequestState({
        required this.currentScene,
    });

    factory NoRequestState.initial() => NoRequestState(
        currentScene: Scene.noRequestScene,
    );

    NoRequestState copyWith({
        Scene? currentScene,
    }) {
    return NoRequestState(
        currentScene: currentScene ?? this.currentScene,
    );
    }

@override
List<Object?> get props => [
    currentScene,
];
}
