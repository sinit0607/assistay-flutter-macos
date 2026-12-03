part of 'log_in_bloc.dart';

    enum Scene {
        homeScene,
    }


class LogInState extends Equatable {
        final Scene currentScene;
        final String username;
        final String isLoadingLogin;
        final String loginButton;

    const LogInState({
        required this.currentScene,
        required this.username,
        required this.isLoadingLogin,
        required this.loginButton,
    });

    factory LogInState.initial() => LogInState(
        currentScene: Scene.homeScene,
        username: 'admin',
        isLoadingLogin: 'false',
        loginButton: 'Login',
    );

    LogInState copyWith({
        Scene? currentScene,
        String? username,
        String? isLoadingLogin,
        String? loginButton,
    }) {
    return LogInState(
        currentScene: currentScene ?? this.currentScene,
        username: username ?? this.username,
        isLoadingLogin: isLoadingLogin ?? this.isLoadingLogin,
        loginButton: loginButton ?? this.loginButton,
    );
    }

@override
List<Object?> get props => [
    currentScene,
    username,
    isLoadingLogin,
    loginButton,
];
}
