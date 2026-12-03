part of 'staff_cancelled_and_status_update_bloc.dart';


abstract class StaffCancelledAndStatusUpdateEvent extends Equatable {
const StaffCancelledAndStatusUpdateEvent();

@override
List<Object?> get props => [];
  }


    class StaffCancelledAndStatusUpdateCurrentSceneEvent extends StaffCancelledAndStatusUpdateEvent {
    final Scene? value;

    const StaffCancelledAndStatusUpdateCurrentSceneEvent(this.value);

    @override
    List<Object?> get props => [value];
      }

