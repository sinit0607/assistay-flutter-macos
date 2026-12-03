part of 'staff_home_bloc.dart';


abstract class StaffHomeEvent extends Equatable {
const StaffHomeEvent();

@override
List<Object?> get props => [];
  }


    class StaffHomeCurrentSceneEvent extends StaffHomeEvent {
    final Scene? value;

    const StaffHomeCurrentSceneEvent(this.value);

    @override
    List<Object?> get props => [value];
      }
    class StaffHomeUserCategoryEvent extends StaffHomeEvent {
    final List<StaffHomeUserCategory>? value;

    const StaffHomeUserCategoryEvent(this.value);

    @override
    List<Object?> get props => [value];
      }
    class StaffHomeNotiReadCountEvent extends StaffHomeEvent {
    final int? value;

    const StaffHomeNotiReadCountEvent(this.value);

    @override
    List<Object?> get props => [value];
      }

class StaffHomeTrigger01A196D6E60473A7924E416F99CB2662OnClickEvent extends StaffHomeEvent {
  const StaffHomeTrigger01A196D6E60473A7924E416F99CB2662OnClickEvent();
}
class StaffHomeTrigger01A1CFBACB7C746BA1ED5C660F7F188FOnLoadEvent extends StaffHomeEvent {
  const StaffHomeTrigger01A1CFBACB7C746BA1ED5C660F7F188FOnLoadEvent();
}
