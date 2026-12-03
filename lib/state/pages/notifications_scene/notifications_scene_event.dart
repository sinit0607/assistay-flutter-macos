part of 'notifications_scene_bloc.dart';


abstract class NotificationsSceneEvent extends Equatable {
const NotificationsSceneEvent();

@override
List<Object?> get props => [];
  }


    class NotificationsSceneFormInputDataEvent extends NotificationsSceneEvent {
    final Map<String, dynamic>? value;

    const NotificationsSceneFormInputDataEvent(this.value);

    @override
    List<Object?> get props => [value];
      }
    class NotificationsSceneFormHeaderDataEvent extends NotificationsSceneEvent {
    final Map<String, dynamic>? value;

    const NotificationsSceneFormHeaderDataEvent(this.value);

    @override
    List<Object?> get props => [value];
      }
    class NotificationsSceneFormMetaDataEvent extends NotificationsSceneEvent {
    final Map<String, dynamic>? value;

    const NotificationsSceneFormMetaDataEvent(this.value);

    @override
    List<Object?> get props => [value];
      }
    class NotificationsSceneFormModelEvent extends NotificationsSceneEvent {
    final Map<String, dynamic>? value;

    const NotificationsSceneFormModelEvent(this.value);

    @override
    List<Object?> get props => [value];
      }

class NotificationsSceneTrigger450ade7e709744c9OnLoadEvent extends NotificationsSceneEvent {
  const NotificationsSceneTrigger450ade7e709744c9OnLoadEvent();
}
class NotificationsSceneTrigger566f06c8d0614103OnLoadEvent extends NotificationsSceneEvent {
  const NotificationsSceneTrigger566f06c8d0614103OnLoadEvent();
}
class NotificationsSceneTriggeraf38d47d4bc54dfbOnClickEvent extends NotificationsSceneEvent {
  const NotificationsSceneTriggeraf38d47d4bc54dfbOnClickEvent();
}
class NotificationsSceneTrigger01A1D40ECD1C75FB924433A6E057D20AOnLoadEvent extends NotificationsSceneEvent {
  const NotificationsSceneTrigger01A1D40ECD1C75FB924433A6E057D20AOnLoadEvent();
}
