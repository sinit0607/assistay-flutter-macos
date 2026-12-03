part of 'edit_room_bloc.dart';

    enum Scene {
        editRoomScene,
    }


class EditRoomState extends Equatable {
        final Scene currentScene;

    const EditRoomState({
        required this.currentScene,
    });

    factory EditRoomState.initial() => EditRoomState(
        currentScene: Scene.editRoomScene,
    );

    EditRoomState copyWith({
        Scene? currentScene,
    }) {
    return EditRoomState(
        currentScene: currentScene ?? this.currentScene,
    );
    }

@override
List<Object?> get props => [
    currentScene,
];
}
