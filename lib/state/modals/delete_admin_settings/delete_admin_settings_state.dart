part of 'delete_admin_settings_bloc.dart';

    enum Scene {
        deleteAdminSettingsScene,
    }


class DeleteAdminSettingsState extends Equatable {
        final Scene currentScene;
        final String deleteId;
        final String actionName;
        final String routeName;

    const DeleteAdminSettingsState({
        required this.currentScene,
        required this.deleteId,
        required this.actionName,
        required this.routeName,
    });

    factory DeleteAdminSettingsState.initial() => DeleteAdminSettingsState(
        currentScene: Scene.deleteAdminSettingsScene,
        deleteId: '',
        actionName: '',
        routeName: '',
    );

    DeleteAdminSettingsState copyWith({
        Scene? currentScene,
        String? deleteId,
        String? actionName,
        String? routeName,
    }) {
    return DeleteAdminSettingsState(
        currentScene: currentScene ?? this.currentScene,
        deleteId: deleteId ?? this.deleteId,
        actionName: actionName ?? this.actionName,
        routeName: routeName ?? this.routeName,
    );
    }

@override
List<Object?> get props => [
    currentScene,
    deleteId,
    actionName,
    routeName,
];
}
