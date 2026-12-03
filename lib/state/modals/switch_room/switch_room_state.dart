part of 'switch_room_bloc.dart';

    enum Scene {
        switchRoomScene,
    }


class SwitchRoomState extends Equatable {
        final Scene currentScene;

    const SwitchRoomState({
        required this.currentScene,
    });

    factory SwitchRoomState.initial() => SwitchRoomState(
        currentScene: Scene.switchRoomScene,
    );

    SwitchRoomState copyWith({
        Scene? currentScene,
    }) {
    return SwitchRoomState(
        currentScene: currentScene ?? this.currentScene,
    );
    }

@override
List<Object?> get props => [
    currentScene,
];
}
