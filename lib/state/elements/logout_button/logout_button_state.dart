part of 'logout_button_bloc.dart';

    enum Scene {
        logoutButtonScene,
    }


class LogoutButtonState extends Equatable {
        final Scene currentScene;
        final String logoutButton;

    const LogoutButtonState({
        required this.currentScene,
        required this.logoutButton,
    });

    factory LogoutButtonState.initial() => LogoutButtonState(
        currentScene: Scene.logoutButtonScene,
        logoutButton: 'default',
    );

    LogoutButtonState copyWith({
        Scene? currentScene,
        String? logoutButton,
    }) {
    return LogoutButtonState(
        currentScene: currentScene ?? this.currentScene,
        logoutButton: logoutButton ?? this.logoutButton,
    );
    }

@override
List<Object?> get props => [
    currentScene,
    logoutButton,
];
}
