part of 'add_room_bloc.dart';


abstract class AddRoomEvent extends Equatable {
const AddRoomEvent();

@override
List<Object?> get props => [];
  }


    class AddRoomCurrentSceneEvent extends AddRoomEvent {
    final Scene? value;

    const AddRoomCurrentSceneEvent(this.value);

    @override
    List<Object?> get props => [value];
      }

class AddRoomTrigger01A19B723535711C98853421FEFE7EFAFormSubmitEvent extends AddRoomEvent {
  const AddRoomTrigger01A19B723535711C98853421FEFE7EFAFormSubmitEvent();
}
class AddRoomTrigger01A19BA070767B6A92FD2F6F2A177DBDOnClickEvent extends AddRoomEvent {
  const AddRoomTrigger01A19BA070767B6A92FD2F6F2A177DBDOnClickEvent();
}
class AddRoomTrigger01A19BA4BE9874DE9FB9DEBBC54B6EB3FormSubmitEvent extends AddRoomEvent {
  const AddRoomTrigger01A19BA4BE9874DE9FB9DEBBC54B6EB3FormSubmitEvent();
}
class AddRoomTrigger01A19C6D3918752A83D0FE3F0A28F7C0FormSubmitEvent extends AddRoomEvent {
  const AddRoomTrigger01A19C6D3918752A83D0FE3F0A28F7C0FormSubmitEvent();
}
class AddRoomTrigger01A1A04A51AC79E8A1AC3C347AE47A15FormSubmitEvent extends AddRoomEvent {
  const AddRoomTrigger01A1A04A51AC79E8A1AC3C347AE47A15FormSubmitEvent();
}
