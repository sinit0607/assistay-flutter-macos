part of 'add_room_bloc.dart';

    enum Scene {
        addRoomScene,
    }


class AddRoomState extends Equatable {
        final Scene currentScene;

    const AddRoomState({
        required this.currentScene,
    });

    factory AddRoomState.initial() => AddRoomState(
        currentScene: Scene.addRoomScene,
    );

    AddRoomState copyWith({
        Scene? currentScene,
    }) {
    return AddRoomState(
        currentScene: currentScene ?? this.currentScene,
    );
    }

@override
List<Object?> get props => [
    currentScene,
];
}
