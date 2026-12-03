part of 'staff_login_bloc.dart';


abstract class StaffLoginEvent extends Equatable {
const StaffLoginEvent();

@override
List<Object?> get props => [];
  }


    class StaffLoginCurrentSceneEvent extends StaffLoginEvent {
    final Scene? value;

    const StaffLoginCurrentSceneEvent(this.value);

    @override
    List<Object?> get props => [value];
      }
    class StaffLoginUsernameEvent extends StaffLoginEvent {
    final String? value;

    const StaffLoginUsernameEvent(this.value);

    @override
    List<Object?> get props => [value];
      }
    class StaffLoginPasswordEvent extends StaffLoginEvent {
    final int? value;

    const StaffLoginPasswordEvent(this.value);

    @override
    List<Object?> get props => [value];
      }

