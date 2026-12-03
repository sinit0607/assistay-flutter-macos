part of 'room_list_bloc.dart';


abstract class RoomListEvent extends Equatable {
const RoomListEvent();

@override
List<Object?> get props => [];
  }


    class RoomListCurrentSceneEvent extends RoomListEvent {
    final Scene? value;

    const RoomListCurrentSceneEvent(this.value);

    @override
    List<Object?> get props => [value];
      }

