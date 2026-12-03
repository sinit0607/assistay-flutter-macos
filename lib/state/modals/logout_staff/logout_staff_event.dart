part of 'logout_staff_bloc.dart';


abstract class LogoutStaffEvent extends Equatable {
const LogoutStaffEvent();

@override
List<Object?> get props => [];
  }


    class LogoutStaffCurrentSceneEvent extends LogoutStaffEvent {
    final Scene? value;

    const LogoutStaffCurrentSceneEvent(this.value);

    @override
    List<Object?> get props => [value];
      }

class LogoutStaffTrigger01A19B4B3DBF741F942E598429EEBCA8OnClickEvent extends LogoutStaffEvent {
  const LogoutStaffTrigger01A19B4B3DBF741F942E598429EEBCA8OnClickEvent();
}
