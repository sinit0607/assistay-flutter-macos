part of 'log_in_bloc.dart';


abstract class LogInEvent extends Equatable {
const LogInEvent();

@override
List<Object?> get props => [];
  }


    class LogInCurrentSceneEvent extends LogInEvent {
    final Scene? value;

    const LogInCurrentSceneEvent(this.value);

    @override
    List<Object?> get props => [value];
      }
    class LogInUsernameEvent extends LogInEvent {
    final String? value;

    const LogInUsernameEvent(this.value);

    @override
    List<Object?> get props => [value];
      }
    class LogInIsLoadingLoginEvent extends LogInEvent {
    final String? value;

    const LogInIsLoadingLoginEvent(this.value);

    @override
    List<Object?> get props => [value];
      }
    class LogInLoginButtonEvent extends LogInEvent {
    final String? value;

    const LogInLoginButtonEvent(this.value);

    @override
    List<Object?> get props => [value];
      }

