part of 'notifications_bloc.dart';


abstract class NotificationsEvent extends Equatable {
const NotificationsEvent();

@override
List<Object?> get props => [];
  }


    class NotificationsCurrentSceneEvent extends NotificationsEvent {
    final Scene? value;

    const NotificationsCurrentSceneEvent(this.value);

    @override
    List<Object?> get props => [value];
      }
    class NotificationsUnreadNotificationEvent extends NotificationsEvent {
    final int? value;

    const NotificationsUnreadNotificationEvent(this.value);

    @override
    List<Object?> get props => [value];
      }

class NotificationsTrigger01A1D40ECD1C75FB924433A6E057D20AOnLoadEvent extends NotificationsEvent {
  const NotificationsTrigger01A1D40ECD1C75FB924433A6E057D20AOnLoadEvent();
}
