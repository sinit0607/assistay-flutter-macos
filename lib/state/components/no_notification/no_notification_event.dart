part of 'no_notification_bloc.dart';


abstract class NoNotificationEvent extends Equatable {
const NoNotificationEvent();

@override
List<Object?> get props => [];
  }


    class NoNotificationCurrentSceneEvent extends NoNotificationEvent {
    final Scene? value;

    const NoNotificationCurrentSceneEvent(this.value);

    @override
    List<Object?> get props => [value];
      }

