part of 'room_selection_dropdown_bloc.dart';

    enum Scene {
        roomSelectionDropdownScene,
    }


class RoomSelectionDropdownState extends Equatable {
        final Scene currentScene;

    const RoomSelectionDropdownState({
        required this.currentScene,
    });

    factory RoomSelectionDropdownState.initial() => RoomSelectionDropdownState(
        currentScene: Scene.roomSelectionDropdownScene,
    );

    RoomSelectionDropdownState copyWith({
        Scene? currentScene,
    }) {
    return RoomSelectionDropdownState(
        currentScene: currentScene ?? this.currentScene,
    );
    }

@override
List<Object?> get props => [
    currentScene,
];
}
