part of 'switcher_scene_bloc.dart';


abstract class SwitcherSceneEvent extends Equatable {
const SwitcherSceneEvent();

@override
List<Object?> get props => [];
  }


    class SwitcherSceneFormHeaderDataEvent extends SwitcherSceneEvent {
    final Map<String, dynamic>? value;

    const SwitcherSceneFormHeaderDataEvent(this.value);

    @override
    List<Object?> get props => [value];
      }
    class SwitcherSceneFormModelEvent extends SwitcherSceneEvent {
    final Map<String, dynamic>? value;

    const SwitcherSceneFormModelEvent(this.value);

    @override
    List<Object?> get props => [value];
      }
    class SwitcherSceneFormMetaDataEvent extends SwitcherSceneEvent {
    final Map<String, dynamic>? value;

    const SwitcherSceneFormMetaDataEvent(this.value);

    @override
    List<Object?> get props => [value];
      }
    class SwitcherSceneFormInputDataEvent extends SwitcherSceneEvent {
    final Map<String, dynamic>? value;

    const SwitcherSceneFormInputDataEvent(this.value);

    @override
    List<Object?> get props => [value];
      }

class SwitcherSceneTrigger9bdd67b5f9a24618FormSubmitEvent extends SwitcherSceneEvent {
  const SwitcherSceneTrigger9bdd67b5f9a24618FormSubmitEvent();
}
