part of 'logout_staff_bloc.dart';

    enum Scene {
        logoutStaffScene,
    }


class LogoutStaffState extends Equatable {
        final Scene currentScene;

    const LogoutStaffState({
        required this.currentScene,
    });

    factory LogoutStaffState.initial() => LogoutStaffState(
        currentScene: Scene.logoutStaffScene,
    );

    LogoutStaffState copyWith({
        Scene? currentScene,
    }) {
    return LogoutStaffState(
        currentScene: currentScene ?? this.currentScene,
    );
    }

@override
List<Object?> get props => [
    currentScene,
];
}
