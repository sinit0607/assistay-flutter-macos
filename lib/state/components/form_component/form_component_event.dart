part of 'form_component_bloc.dart';


abstract class FormComponentEvent extends Equatable {
const FormComponentEvent();

@override
List<Object?> get props => [];
  }


    class FormComponentCurrentSceneEvent extends FormComponentEvent {
    final Scene? value;

    const FormComponentCurrentSceneEvent(this.value);

    @override
    List<Object?> get props => [value];
      }

class FormComponentTrigger01A19BBBEBED7AC790A1751CA67F8D02FormSubmitEvent extends FormComponentEvent {
  const FormComponentTrigger01A19BBBEBED7AC790A1751CA67F8D02FormSubmitEvent();
}
