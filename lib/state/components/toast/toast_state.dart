part of 'toast_bloc.dart';

    enum Scene {
        toastScene,
    }


class ToastState extends Equatable {
        final Scene currentScene;

    const ToastState({
        required this.currentScene,
    });

    factory ToastState.initial() => ToastState(
        currentScene: Scene.toastScene,
    );

    ToastState copyWith({
        Scene? currentScene,
    }) {
    return ToastState(
        currentScene: currentScene ?? this.currentScene,
    );
    }

@override
List<Object?> get props => [
    currentScene,
];
}
