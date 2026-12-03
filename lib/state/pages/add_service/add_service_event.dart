part of 'add_service_bloc.dart';


abstract class AddServiceEvent extends Equatable {
const AddServiceEvent();

@override
List<Object?> get props => [];
  }


    class AddServiceCurrentSceneEvent extends AddServiceEvent {
    final Scene? value;

    const AddServiceCurrentSceneEvent(this.value);

    @override
    List<Object?> get props => [value];
      }

class AddServiceTrigger01A19B7214D67EF888834CB2F56CB329FormSubmitEvent extends AddServiceEvent {
  const AddServiceTrigger01A19B7214D67EF888834CB2F56CB329FormSubmitEvent();
}
class AddServiceTrigger01A19C6DAB097EA58B64592D44D76FDBFormSubmitEvent extends AddServiceEvent {
  const AddServiceTrigger01A19C6DAB097EA58B64592D44D76FDBFormSubmitEvent();
}
