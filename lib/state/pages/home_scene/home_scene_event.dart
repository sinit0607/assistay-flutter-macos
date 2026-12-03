part of 'home_scene_bloc.dart';


abstract class HomeSceneEvent extends Equatable {
const HomeSceneEvent();

@override
List<Object?> get props => [];
  }


    class HomeSceneFormHeaderDataEvent extends HomeSceneEvent {
    final Map<String, dynamic>? value;

    const HomeSceneFormHeaderDataEvent(this.value);

    @override
    List<Object?> get props => [value];
      }
    class HomeSceneFormMetaDataEvent extends HomeSceneEvent {
    final Map<String, dynamic>? value;

    const HomeSceneFormMetaDataEvent(this.value);

    @override
    List<Object?> get props => [value];
      }
    class HomeSceneFormInputDataEvent extends HomeSceneEvent {
    final Map<String, dynamic>? value;

    const HomeSceneFormInputDataEvent(this.value);

    @override
    List<Object?> get props => [value];
      }
    class HomeSceneFormModelEvent extends HomeSceneEvent {
    final Map<String, dynamic>? value;

    const HomeSceneFormModelEvent(this.value);

    @override
    List<Object?> get props => [value];
      }
    class HomeSceneDefaultDropdownStateEvent extends HomeSceneEvent {
    final List<HomeSceneDefaultDropdownState>? value;

    const HomeSceneDefaultDropdownStateEvent(this.value);

    @override
    List<Object?> get props => [value];
      }
    class HomeSceneFormInputData01A1A0A502B17527A5FDB7F4662468E2Event extends HomeSceneEvent {
    final Map<String, dynamic>? value;

    const HomeSceneFormInputData01A1A0A502B17527A5FDB7F4662468E2Event(this.value);

    @override
    List<Object?> get props => [value];
      }
    class HomeSceneFormHeaderData66bc660a9eeeEvent extends HomeSceneEvent {
    final Map<String, dynamic>? value;

    const HomeSceneFormHeaderData66bc660a9eeeEvent(this.value);

    @override
    List<Object?> get props => [value];
      }
    class HomeSceneFormModel3b4f6934c9f9Event extends HomeSceneEvent {
    final Map<String, dynamic>? value;

    const HomeSceneFormModel3b4f6934c9f9Event(this.value);

    @override
    List<Object?> get props => [value];
      }
    class HomeSceneFormMetaDataE17dd900dbeaEvent extends HomeSceneEvent {
    final Map<String, dynamic>? value;

    const HomeSceneFormMetaDataE17dd900dbeaEvent(this.value);

    @override
    List<Object?> get props => [value];
      }

class HomeSceneTrigger31cebff3f2054da0OnClickEvent extends HomeSceneEvent {
  const HomeSceneTrigger31cebff3f2054da0OnClickEvent();
}
class HomeSceneTriggerd5efb4f84fcc4782FormSubmitEvent extends HomeSceneEvent {
  const HomeSceneTriggerd5efb4f84fcc4782FormSubmitEvent();
}
