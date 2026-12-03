part of 'staff_request_accept_bloc.dart';


abstract class StaffRequestAcceptEvent extends Equatable {
const StaffRequestAcceptEvent();

@override
List<Object?> get props => [];
  }


    class StaffRequestAcceptCurrentSceneEvent extends StaffRequestAcceptEvent {
    final Scene? value;

    const StaffRequestAcceptCurrentSceneEvent(this.value);

    @override
    List<Object?> get props => [value];
      }
    class StaffRequestAcceptMarkAsCompletedBtnEvent extends StaffRequestAcceptEvent {
    final String? value;

    const StaffRequestAcceptMarkAsCompletedBtnEvent(this.value);

    @override
    List<Object?> get props => [value];
      }
    class StaffRequestAcceptUploadedVideoFileEvent extends StaffRequestAcceptEvent {
    final String? value;

    const StaffRequestAcceptUploadedVideoFileEvent(this.value);

    @override
    List<Object?> get props => [value];
      }
    class StaffRequestAcceptFileUploadedStatusEvent extends StaffRequestAcceptEvent {
    final StaffRequestAcceptFileUploadedStatus? value;

    const StaffRequestAcceptFileUploadedStatusEvent(this.value);

    @override
    List<Object?> get props => [value];
      }

class StaffRequestAcceptTrigger01A1AC1D946675EA8076EB13FF437226OnClickEvent extends StaffRequestAcceptEvent {
  const StaffRequestAcceptTrigger01A1AC1D946675EA8076EB13FF437226OnClickEvent();
}
class StaffRequestAcceptTrigger01A1D594CBA57567A1E654A7AA2B5606OnClickEvent extends StaffRequestAcceptEvent {
  const StaffRequestAcceptTrigger01A1D594CBA57567A1E654A7AA2B5606OnClickEvent();
}
class StaffRequestAcceptTrigger01A1DE414DD5747C95A2F2B4B5A627C7OnLoadEvent extends StaffRequestAcceptEvent {
  const StaffRequestAcceptTrigger01A1DE414DD5747C95A2F2B4B5A627C7OnLoadEvent();
}
