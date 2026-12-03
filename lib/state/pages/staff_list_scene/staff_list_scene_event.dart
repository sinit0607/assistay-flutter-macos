part of 'staff_list_scene_bloc.dart';


abstract class StaffListSceneEvent extends Equatable {
const StaffListSceneEvent();

@override
List<Object?> get props => [];
  }


    class StaffListSceneFormInputDataEvent extends StaffListSceneEvent {
    final Map<String, dynamic>? value;

    const StaffListSceneFormInputDataEvent(this.value);

    @override
    List<Object?> get props => [value];
      }
    class StaffListSceneFormHeaderDataEvent extends StaffListSceneEvent {
    final Map<String, dynamic>? value;

    const StaffListSceneFormHeaderDataEvent(this.value);

    @override
    List<Object?> get props => [value];
      }
    class StaffListSceneFormMetaDataEvent extends StaffListSceneEvent {
    final Map<String, dynamic>? value;

    const StaffListSceneFormMetaDataEvent(this.value);

    @override
    List<Object?> get props => [value];
      }
    class StaffListSceneFormModelEvent extends StaffListSceneEvent {
    final Map<String, dynamic>? value;

    const StaffListSceneFormModelEvent(this.value);

    @override
    List<Object?> get props => [value];
      }
    class StaffListSceneFormInputData01A18C868D7270B7AD49E5A618DAA8BAEvent extends StaffListSceneEvent {
    final Map<String, dynamic>? value;

    const StaffListSceneFormInputData01A18C868D7270B7AD49E5A618DAA8BAEvent(this.value);

    @override
    List<Object?> get props => [value];
      }
    class StaffListSceneFormModelDce82ce0e82aEvent extends StaffListSceneEvent {
    final Map<String, dynamic>? value;

    const StaffListSceneFormModelDce82ce0e82aEvent(this.value);

    @override
    List<Object?> get props => [value];
      }
    class StaffListSceneFormHeaderDataE1a20ba0a108Event extends StaffListSceneEvent {
    final Map<String, dynamic>? value;

    const StaffListSceneFormHeaderDataE1a20ba0a108Event(this.value);

    @override
    List<Object?> get props => [value];
      }
    class StaffListSceneFormMetaData69205c36516cEvent extends StaffListSceneEvent {
    final Map<String, dynamic>? value;

    const StaffListSceneFormMetaData69205c36516cEvent(this.value);

    @override
    List<Object?> get props => [value];
      }

class StaffListSceneTrigger38f1de5ed3e34be4OnChangeEvent extends StaffListSceneEvent {
  const StaffListSceneTrigger38f1de5ed3e34be4OnChangeEvent();
}
class StaffListSceneTrigger4bf7e65579844919OnClickEvent extends StaffListSceneEvent {
  final dynamic item;
  const StaffListSceneTrigger4bf7e65579844919OnClickEvent({this.item});
  @override
  List<Object?> get props => [item];
}
class StaffListSceneTrigger656f3429926c4982OnLoadEvent extends StaffListSceneEvent {
  const StaffListSceneTrigger656f3429926c4982OnLoadEvent();
}
class StaffListSceneTrigger8264b92be9fe410bOnClickEvent extends StaffListSceneEvent {
  const StaffListSceneTrigger8264b92be9fe410bOnClickEvent();
}
class StaffListSceneTriggera1d94a2575d54589FormSubmitEvent extends StaffListSceneEvent {
  const StaffListSceneTriggera1d94a2575d54589FormSubmitEvent();
}
class StaffListSceneTriggerd87fe668df764042OnClickEvent extends StaffListSceneEvent {
  const StaffListSceneTriggerd87fe668df764042OnClickEvent();
}
class StaffListSceneTrigger01A1885352C470F9B887709C41884B14OnClickEvent extends StaffListSceneEvent {
  const StaffListSceneTrigger01A1885352C470F9B887709C41884B14OnClickEvent();
}
class StaffListSceneTrigger01A18C809CD679BFB9F0B6037B639138OnHoverEvent extends StaffListSceneEvent {
  const StaffListSceneTrigger01A18C809CD679BFB9F0B6037B639138OnHoverEvent();
}
class StaffListSceneTrigger01A1C4C116B678EFA90D9BF5A09AECB1OnClickEvent extends StaffListSceneEvent {
  const StaffListSceneTrigger01A1C4C116B678EFA90D9BF5A09AECB1OnClickEvent();
}
