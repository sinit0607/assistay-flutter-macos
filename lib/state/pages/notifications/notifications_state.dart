part of 'notifications_bloc.dart';

    enum Scene {
        notificationsScene,
    }


class NotificationsState extends Equatable {
        final Scene currentScene;
        final int unreadNotification;

    const NotificationsState({
        required this.currentScene,
        required this.unreadNotification,
    });

    factory NotificationsState.initial() => NotificationsState(
        currentScene: Scene.notificationsScene,
        unreadNotification:  0,
    );

    NotificationsState copyWith({
        Scene? currentScene,
        int? unreadNotification,
    }) {
    return NotificationsState(
        currentScene: currentScene ?? this.currentScene,
        unreadNotification: unreadNotification ?? this.unreadNotification,
    );
    }

@override
List<Object?> get props => [
    currentScene,
    unreadNotification,
];
}
