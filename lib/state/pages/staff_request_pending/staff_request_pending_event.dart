part of 'staff_request_pending_bloc.dart';


abstract class StaffRequestPendingEvent extends Equatable {
const StaffRequestPendingEvent();

@override
List<Object?> get props => [];
  }


    class StaffRequestPendingCurrentSceneEvent extends StaffRequestPendingEvent {
    final Scene? value;

    const StaffRequestPendingCurrentSceneEvent(this.value);

    @override
    List<Object?> get props => [value];
      }
    class StaffRequestPendingAcceptReqBtnEvent extends StaffRequestPendingEvent {
    final String? value;

    const StaffRequestPendingAcceptReqBtnEvent(this.value);

    @override
    List<Object?> get props => [value];
      }

class StaffRequestPendingTrigger01A196EB52827F61AD5506C0E1A44037OnLoadEvent extends StaffRequestPendingEvent {
  const StaffRequestPendingTrigger01A196EB52827F61AD5506C0E1A44037OnLoadEvent();
}
class StaffRequestPendingTrigger01A19CACB6F87CC29C28051BD1E14FECOnClickEvent extends StaffRequestPendingEvent {
  const StaffRequestPendingTrigger01A19CACB6F87CC29C28051BD1E14FECOnClickEvent();
}
