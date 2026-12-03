part of 'staff_request_bloc.dart';


abstract class StaffRequestEvent extends Equatable {
const StaffRequestEvent();

@override
List<Object?> get props => [];
  }


    class StaffRequestCurrentSceneEvent extends StaffRequestEvent {
    final Scene? value;

    const StaffRequestCurrentSceneEvent(this.value);

    @override
    List<Object?> get props => [value];
      }

