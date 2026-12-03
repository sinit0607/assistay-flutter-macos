part of 'staff_list_bloc.dart';


abstract class StaffListEvent extends Equatable {
const StaffListEvent();

@override
List<Object?> get props => [];
  }


    class StaffListCurrentSceneEvent extends StaffListEvent {
    final Scene? value;

    const StaffListCurrentSceneEvent(this.value);

    @override
    List<Object?> get props => [value];
      }

class StaffListTrigger01A1885352C470F9B887709C41884B14OnClickEvent extends StaffListEvent {
  const StaffListTrigger01A1885352C470F9B887709C41884B14OnClickEvent();
}
class StaffListTrigger01A18C809CD679BFB9F0B6037B639138OnHoverEvent extends StaffListEvent {
  const StaffListTrigger01A18C809CD679BFB9F0B6037B639138OnHoverEvent();
}
class StaffListTrigger01A1C4C116B678EFA90D9BF5A09AECB1OnClickEvent extends StaffListEvent {
  const StaffListTrigger01A1C4C116B678EFA90D9BF5A09AECB1OnClickEvent();
}
