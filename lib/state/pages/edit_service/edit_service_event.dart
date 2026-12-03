part of 'edit_service_bloc.dart';


abstract class EditServiceEvent extends Equatable {
const EditServiceEvent();

@override
List<Object?> get props => [];
  }


    class EditServiceCurrentSceneEvent extends EditServiceEvent {
    final Scene? value;

    const EditServiceCurrentSceneEvent(this.value);

    @override
    List<Object?> get props => [value];
      }

class EditServiceTrigger01A19FF097FE7DC99242E0D283602F5FFormSubmitEvent extends EditServiceEvent {
  const EditServiceTrigger01A19FF097FE7DC99242E0D283602F5FFormSubmitEvent();
}
class EditServiceTrigger01A1A05450B27A30AA344CAA5C24C320OnClickEvent extends EditServiceEvent {
  const EditServiceTrigger01A1A05450B27A30AA344CAA5C24C320OnClickEvent();
}
class EditServiceTrigger01A1A05514B57E5184D575497BC25B50OnClickEvent extends EditServiceEvent {
  const EditServiceTrigger01A1A05514B57E5184D575497BC25B50OnClickEvent();
}
class EditServiceTrigger01A1A0C5CEB67F45B724A71F48ABDA0AOnClickEvent extends EditServiceEvent {
  const EditServiceTrigger01A1A0C5CEB67F45B724A71F48ABDA0AOnClickEvent();
}
class EditServiceTrigger01A1A0ED353E7529ACEB847FB56D82F6OnClickEvent extends EditServiceEvent {
  const EditServiceTrigger01A1A0ED353E7529ACEB847FB56D82F6OnClickEvent();
}
class EditServiceTrigger01A1A183D44C71EC8466B37FCDCEB1C1OnClickEvent extends EditServiceEvent {
  const EditServiceTrigger01A1A183D44C71EC8466B37FCDCEB1C1OnClickEvent();
}
class EditServiceTrigger01A19B5CFF5979E09C392E5067DB464AFormSubmitEvent extends EditServiceEvent {
  const EditServiceTrigger01A19B5CFF5979E09C392E5067DB464AFormSubmitEvent();
}
