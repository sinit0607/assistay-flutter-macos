part of 'all_request_new_scene_bloc.dart';


abstract class AllRequestNewSceneEvent extends Equatable {
const AllRequestNewSceneEvent();

@override
List<Object?> get props => [];
  }


    class AllRequestNewSceneAllRequestEvent extends AllRequestNewSceneEvent {
    final List<String>? value;

    const AllRequestNewSceneAllRequestEvent(this.value);

    @override
    List<Object?> get props => [value];
      }
    class AllRequestNewSceneFormInputDataEvent extends AllRequestNewSceneEvent {
    final Map<String, dynamic>? value;

    const AllRequestNewSceneFormInputDataEvent(this.value);

    @override
    List<Object?> get props => [value];
      }
    class AllRequestNewSceneFormModelEvent extends AllRequestNewSceneEvent {
    final Map<String, dynamic>? value;

    const AllRequestNewSceneFormModelEvent(this.value);

    @override
    List<Object?> get props => [value];
      }
    class AllRequestNewSceneFormMetaDataEvent extends AllRequestNewSceneEvent {
    final Map<String, dynamic>? value;

    const AllRequestNewSceneFormMetaDataEvent(this.value);

    @override
    List<Object?> get props => [value];
      }
    class AllRequestNewSceneFormHeaderDataEvent extends AllRequestNewSceneEvent {
    final Map<String, dynamic>? value;

    const AllRequestNewSceneFormHeaderDataEvent(this.value);

    @override
    List<Object?> get props => [value];
      }
    class AllRequestNewSceneFormInputData01A1E903DBCF7195B68264A8E5BD12F5Event extends AllRequestNewSceneEvent {
    final Map<String, dynamic>? value;

    const AllRequestNewSceneFormInputData01A1E903DBCF7195B68264A8E5BD12F5Event(this.value);

    @override
    List<Object?> get props => [value];
      }
    class AllRequestNewSceneFormMetaData1c15bd9a4442Event extends AllRequestNewSceneEvent {
    final Map<String, dynamic>? value;

    const AllRequestNewSceneFormMetaData1c15bd9a4442Event(this.value);

    @override
    List<Object?> get props => [value];
      }
    class AllRequestNewSceneFormModel460632e0ab2cEvent extends AllRequestNewSceneEvent {
    final Map<String, dynamic>? value;

    const AllRequestNewSceneFormModel460632e0ab2cEvent(this.value);

    @override
    List<Object?> get props => [value];
      }
    class AllRequestNewSceneFormHeaderDataD937419d7c3aEvent extends AllRequestNewSceneEvent {
    final Map<String, dynamic>? value;

    const AllRequestNewSceneFormHeaderDataD937419d7c3aEvent(this.value);

    @override
    List<Object?> get props => [value];
      }

class AllRequestNewSceneTrigger21ae96efe1f041f5FormSubmitEvent extends AllRequestNewSceneEvent {
  const AllRequestNewSceneTrigger21ae96efe1f041f5FormSubmitEvent();
}
class AllRequestNewSceneTrigger01A1E901456577C7AD689E5D9AA86C14FormSubmitEvent extends AllRequestNewSceneEvent {
  const AllRequestNewSceneTrigger01A1E901456577C7AD689E5D9AA86C14FormSubmitEvent();
}
