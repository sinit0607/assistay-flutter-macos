part of 'request_card_bloc.dart';

    enum Scene {
        requestCardScene,
    }


class RequestCardState extends Equatable {
        final Scene currentScene;

    const RequestCardState({
        required this.currentScene,
    });

    factory RequestCardState.initial() => RequestCardState(
        currentScene: Scene.requestCardScene,
    );

    RequestCardState copyWith({
        Scene? currentScene,
    }) {
    return RequestCardState(
        currentScene: currentScene ?? this.currentScene,
    );
    }

@override
List<Object?> get props => [
    currentScene,
];
}
