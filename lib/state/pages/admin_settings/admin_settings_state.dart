part of 'admin_settings_bloc.dart';

    enum Scene {
        adminSettingsScene,
    }


class AdminSettingsState extends Equatable {
        final Scene currentScene;

    const AdminSettingsState({
        required this.currentScene,
    });

    factory AdminSettingsState.initial() => AdminSettingsState(
        currentScene: Scene.adminSettingsScene,
    );

    AdminSettingsState copyWith({
        Scene? currentScene,
    }) {
    return AdminSettingsState(
        currentScene: currentScene ?? this.currentScene,
    );
    }

@override
List<Object?> get props => [
    currentScene,
];
}
