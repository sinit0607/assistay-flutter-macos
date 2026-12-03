part of 'logout_button_bloc.dart';


abstract class LogoutButtonEvent extends Equatable {
const LogoutButtonEvent();

@override
List<Object?> get props => [];
  }


    class LogoutButtonCurrentSceneEvent extends LogoutButtonEvent {
    final Scene? value;

    const LogoutButtonCurrentSceneEvent(this.value);

    @override
    List<Object?> get props => [value];
      }
    class LogoutButtonLogoutButtonEvent extends LogoutButtonEvent {
    final String? value;

    const LogoutButtonLogoutButtonEvent(this.value);

    @override
    List<Object?> get props => [value];
      }

