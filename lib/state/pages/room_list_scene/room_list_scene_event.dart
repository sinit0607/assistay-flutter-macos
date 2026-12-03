part of 'room_list_scene_bloc.dart';


abstract class RoomListSceneEvent extends Equatable {
const RoomListSceneEvent();

@override
List<Object?> get props => [];
  }


    class RoomListSceneFormMetaDataEvent extends RoomListSceneEvent {
    final Map<String, dynamic>? value;

    const RoomListSceneFormMetaDataEvent(this.value);

    @override
    List<Object?> get props => [value];
      }
    class RoomListSceneFormInputDataEvent extends RoomListSceneEvent {
    final Map<String, dynamic>? value;

    const RoomListSceneFormInputDataEvent(this.value);

    @override
    List<Object?> get props => [value];
      }
    class RoomListSceneFormModelEvent extends RoomListSceneEvent {
    final Map<String, dynamic>? value;

    const RoomListSceneFormModelEvent(this.value);

    @override
    List<Object?> get props => [value];
      }
    class RoomListSceneFormHeaderDataEvent extends RoomListSceneEvent {
    final Map<String, dynamic>? value;

    const RoomListSceneFormHeaderDataEvent(this.value);

    @override
    List<Object?> get props => [value];
      }

class RoomListSceneTrigger2093fdbdac524fa0OnLoadEvent extends RoomListSceneEvent {
  const RoomListSceneTrigger2093fdbdac524fa0OnLoadEvent();
}
class RoomListSceneTrigger405227d70a5f4f7fFormSubmitEvent extends RoomListSceneEvent {
  const RoomListSceneTrigger405227d70a5f4f7fFormSubmitEvent();
}
class RoomListSceneTrigger42f403b02f8a474cOnClickEvent extends RoomListSceneEvent {
  const RoomListSceneTrigger42f403b02f8a474cOnClickEvent();
}
class RoomListSceneTrigger729106c52d3a4218OnChangeEvent extends RoomListSceneEvent {
  const RoomListSceneTrigger729106c52d3a4218OnChangeEvent();
}
class RoomListSceneTriggera854d7ae089d4183OnClickEvent extends RoomListSceneEvent {
  final dynamic item;
  const RoomListSceneTriggera854d7ae089d4183OnClickEvent({this.item});
  @override
  List<Object?> get props => [item];
}
class RoomListSceneTriggerb706f0aa96ed4d68OnClickEvent extends RoomListSceneEvent {
  const RoomListSceneTriggerb706f0aa96ed4d68OnClickEvent();
}
