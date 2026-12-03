part of 'edit_room_bloc.dart';


abstract class EditRoomEvent extends Equatable {
const EditRoomEvent();

@override
List<Object?> get props => [];
  }


    class EditRoomCurrentSceneEvent extends EditRoomEvent {
    final Scene? value;

    const EditRoomCurrentSceneEvent(this.value);

    @override
    List<Object?> get props => [value];
      }

class EditRoomTrigger01A19FF112B9706CBB2C40C0098A539DFormSubmitEvent extends EditRoomEvent {
  const EditRoomTrigger01A19FF112B9706CBB2C40C0098A539DFormSubmitEvent();
}
class EditRoomTrigger01A1A05837EC7ACEA303C69BD33E1A09OnClickEvent extends EditRoomEvent {
  const EditRoomTrigger01A1A05837EC7ACEA303C69BD33E1A09OnClickEvent();
}
class EditRoomTrigger01A1A058F5ED7DDF82F6D6287C81281BOnClickEvent extends EditRoomEvent {
  const EditRoomTrigger01A1A058F5ED7DDF82F6D6287C81281BOnClickEvent();
}
class EditRoomTrigger01A1A0592D867F4B9F407A25BB1708F9OnClickEvent extends EditRoomEvent {
  const EditRoomTrigger01A1A0592D867F4B9F407A25BB1708F9OnClickEvent();
}
class EditRoomTrigger01A1A0C386147053A841DD4EA4B76501OnClickEvent extends EditRoomEvent {
  const EditRoomTrigger01A1A0C386147053A841DD4EA4B76501OnClickEvent();
}
class EditRoomTrigger01A1A13C1190738A89E8E52814BA1A70OnClickEvent extends EditRoomEvent {
  const EditRoomTrigger01A1A13C1190738A89E8E52814BA1A70OnClickEvent();
}
class EditRoomTrigger01A1A13C7D6878E0962C56302738CD50OnClickEvent extends EditRoomEvent {
  const EditRoomTrigger01A1A13C7D6878E0962C56302738CD50OnClickEvent();
}
class EditRoomTrigger01A1A17FBA7072E89F62E41CF78BA0EEOnClickEvent extends EditRoomEvent {
  const EditRoomTrigger01A1A17FBA7072E89F62E41CF78BA0EEOnClickEvent();
}
class EditRoomTrigger01A1A1B2B73572ECB71D01C2DD45C624FormSubmitEvent extends EditRoomEvent {
  const EditRoomTrigger01A1A1B2B73572ECB71D01C2DD45C624FormSubmitEvent();
}
