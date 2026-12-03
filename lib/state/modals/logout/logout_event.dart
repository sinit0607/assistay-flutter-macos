part of 'logout_bloc.dart';


abstract class LogoutEvent extends Equatable {
const LogoutEvent();

@override
List<Object?> get props => [];
  }


    class LogoutCurrentSceneEvent extends LogoutEvent {
    final Scene? value;

    const LogoutCurrentSceneEvent(this.value);

    @override
    List<Object?> get props => [value];
      }

class LogoutTrigger01A18D38C81C7634854C4588871DD768OnClickEvent extends LogoutEvent {
  const LogoutTrigger01A18D38C81C7634854C4588871DD768OnClickEvent();
}
