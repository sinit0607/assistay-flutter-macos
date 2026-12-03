part of 'outline_button_bloc.dart';

    enum Scene {
        outlineButtonScene,
    }


class OutlineButtonState extends Equatable {
        final Scene currentScene;
        final String cancelRequest;

    const OutlineButtonState({
        required this.currentScene,
        required this.cancelRequest,
    });

    factory OutlineButtonState.initial() => OutlineButtonState(
        currentScene: Scene.outlineButtonScene,
        cancelRequest: 'default',
    );

    OutlineButtonState copyWith({
        Scene? currentScene,
        String? cancelRequest,
    }) {
    return OutlineButtonState(
        currentScene: currentScene ?? this.currentScene,
        cancelRequest: cancelRequest ?? this.cancelRequest,
    );
    }

@override
List<Object?> get props => [
    currentScene,
    cancelRequest,
];
}
