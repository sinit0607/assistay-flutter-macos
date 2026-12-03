part of 'staff_login_scene_bloc.dart';


abstract class StaffLoginSceneEvent extends Equatable {
const StaffLoginSceneEvent();

@override
List<Object?> get props => [];
  }


    class StaffLoginSceneFormInputDataEvent extends StaffLoginSceneEvent {
    final Map<String, dynamic>? value;

    const StaffLoginSceneFormInputDataEvent(this.value);

    @override
    List<Object?> get props => [value];
      }
    class StaffLoginSceneFormMetaData92ea0b2dea5cEvent extends StaffLoginSceneEvent {
    final Map<String, dynamic>? value;

    const StaffLoginSceneFormMetaData92ea0b2dea5cEvent(this.value);

    @override
    List<Object?> get props => [value];
      }
    class StaffLoginSceneFormHeaderData1f8d6633ddf9Event extends StaffLoginSceneEvent {
    final Map<String, dynamic>? value;

    const StaffLoginSceneFormHeaderData1f8d6633ddf9Event(this.value);

    @override
    List<Object?> get props => [value];
      }
    class StaffLoginSceneFormModel691e4d313a8dEvent extends StaffLoginSceneEvent {
    final Map<String, dynamic>? value;

    const StaffLoginSceneFormModel691e4d313a8dEvent(this.value);

    @override
    List<Object?> get props => [value];
      }

class StaffLoginSceneTrigger132b654773be41bfOnClickEvent extends StaffLoginSceneEvent {
  const StaffLoginSceneTrigger132b654773be41bfOnClickEvent();
}
class StaffLoginSceneTriggerfc4e4acbb4264614OnClickEvent extends StaffLoginSceneEvent {
  const StaffLoginSceneTriggerfc4e4acbb4264614OnClickEvent();
}
