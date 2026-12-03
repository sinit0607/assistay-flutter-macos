part of 'form_component_scene_bloc.dart';


abstract class FormComponentSceneEvent extends Equatable {
const FormComponentSceneEvent();

@override
List<Object?> get props => [];
  }


    class FormComponentSceneFormHeaderDataEvent extends FormComponentSceneEvent {
    final Map<String, dynamic>? value;

    const FormComponentSceneFormHeaderDataEvent(this.value);

    @override
    List<Object?> get props => [value];
      }
    class FormComponentSceneFormModelEvent extends FormComponentSceneEvent {
    final Map<String, dynamic>? value;

    const FormComponentSceneFormModelEvent(this.value);

    @override
    List<Object?> get props => [value];
      }
    class FormComponentSceneFormMetaDataEvent extends FormComponentSceneEvent {
    final Map<String, dynamic>? value;

    const FormComponentSceneFormMetaDataEvent(this.value);

    @override
    List<Object?> get props => [value];
      }
    class FormComponentSceneFormInputDataEvent extends FormComponentSceneEvent {
    final Map<String, dynamic>? value;

    const FormComponentSceneFormInputDataEvent(this.value);

    @override
    List<Object?> get props => [value];
      }
    class FormComponentSceneFormHeaderData4831d5b96b3dEvent extends FormComponentSceneEvent {
    final Map<String, dynamic>? value;

    const FormComponentSceneFormHeaderData4831d5b96b3dEvent(this.value);

    @override
    List<Object?> get props => [value];
      }
    class FormComponentSceneFormMetaDataA26acf5fe914Event extends FormComponentSceneEvent {
    final Map<String, dynamic>? value;

    const FormComponentSceneFormMetaDataA26acf5fe914Event(this.value);

    @override
    List<Object?> get props => [value];
      }
    class FormComponentSceneFormModel31e3f28ba33fEvent extends FormComponentSceneEvent {
    final Map<String, dynamic>? value;

    const FormComponentSceneFormModel31e3f28ba33fEvent(this.value);

    @override
    List<Object?> get props => [value];
      }

class FormComponentSceneTrigger01A19BBBEBED7AC790A1751CA67F8D02FormSubmitEvent extends FormComponentSceneEvent {
  const FormComponentSceneTrigger01A19BBBEBED7AC790A1751CA67F8D02FormSubmitEvent();
}
