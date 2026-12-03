part of 'edit_service_bloc.dart';

    enum Scene {
        editServiceScene,
    }


class EditServiceState extends Equatable {
        final Scene currentScene;

    const EditServiceState({
        required this.currentScene,
    });

    factory EditServiceState.initial() => EditServiceState(
        currentScene: Scene.editServiceScene,
    );

    EditServiceState copyWith({
        Scene? currentScene,
    }) {
    return EditServiceState(
        currentScene: currentScene ?? this.currentScene,
    );
    }

@override
List<Object?> get props => [
    currentScene,
];
}
