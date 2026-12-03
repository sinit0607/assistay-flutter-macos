part of 'logout_bloc.dart';

    enum Scene {
        logoutScene,
    }


class LogoutState extends Equatable {
        final Scene currentScene;

    const LogoutState({
        required this.currentScene,
    });

    factory LogoutState.initial() => LogoutState(
        currentScene: Scene.logoutScene,
    );

    LogoutState copyWith({
        Scene? currentScene,
    }) {
    return LogoutState(
        currentScene: currentScene ?? this.currentScene,
    );
    }

@override
List<Object?> get props => [
    currentScene,
];
}
