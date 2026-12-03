part of 'room_selection_dropdown_bloc.dart';


abstract class RoomSelectionDropdownEvent extends Equatable {
const RoomSelectionDropdownEvent();

@override
List<Object?> get props => [];
  }


    class RoomSelectionDropdownCurrentSceneEvent extends RoomSelectionDropdownEvent {
    final Scene? value;

    const RoomSelectionDropdownCurrentSceneEvent(this.value);

    @override
    List<Object?> get props => [value];
      }

