part of 'room_list_bloc.dart';

    enum Scene {
        roomListScene,
    }


class RoomListState extends Equatable {
        final Scene currentScene;

    const RoomListState({
        required this.currentScene,
    });

    factory RoomListState.initial() => RoomListState(
        currentScene: Scene.roomListScene,
    );

    RoomListState copyWith({
        Scene? currentScene,
    }) {
    return RoomListState(
        currentScene: currentScene ?? this.currentScene,
    );
    }

@override
List<Object?> get props => [
    currentScene,
];
}
