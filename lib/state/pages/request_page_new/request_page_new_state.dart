part of 'request_page_new_bloc.dart';

    enum Scene {
        requestPageNewScene,
    }


class RequestPageNewState extends Equatable {
        final Scene currentScene;

    const RequestPageNewState({
        required this.currentScene,
    });

    factory RequestPageNewState.initial() => RequestPageNewState(
        currentScene: Scene.requestPageNewScene,
    );

    RequestPageNewState copyWith({
        Scene? currentScene,
    }) {
    return RequestPageNewState(
        currentScene: currentScene ?? this.currentScene,
    );
    }

@override
List<Object?> get props => [
    currentScene,
];
}
