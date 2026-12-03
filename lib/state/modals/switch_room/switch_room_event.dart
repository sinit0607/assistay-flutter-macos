part of 'switch_room_bloc.dart';


abstract class SwitchRoomEvent extends Equatable {
const SwitchRoomEvent();

@override
List<Object?> get props => [];
  }


    class SwitchRoomCurrentSceneEvent extends SwitchRoomEvent {
    final Scene? value;

    const SwitchRoomCurrentSceneEvent(this.value);

    @override
    List<Object?> get props => [value];
      }

class SwitchRoomTrigger01A182E3056975B2A375C191BD3E7366OnLoadEvent extends SwitchRoomEvent {
  const SwitchRoomTrigger01A182E3056975B2A375C191BD3E7366OnLoadEvent();
}
