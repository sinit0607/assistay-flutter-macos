part of 'staff_login_bloc.dart';

    enum Scene {
        staffLoginScene,
    }


class StaffLoginState extends Equatable {
        final Scene currentScene;
        final String username;
        final int password;

    const StaffLoginState({
        required this.currentScene,
        required this.username,
        required this.password,
    });

    factory StaffLoginState.initial() => StaffLoginState(
        currentScene: Scene.staffLoginScene,
        username: 'admin',
        password: 287429,
    );

    StaffLoginState copyWith({
        Scene? currentScene,
        String? username,
        int? password,
    }) {
    return StaffLoginState(
        currentScene: currentScene ?? this.currentScene,
        username: username ?? this.username,
        password: password ?? this.password,
    );
    }

@override
List<Object?> get props => [
    currentScene,
    username,
    password,
];
}
