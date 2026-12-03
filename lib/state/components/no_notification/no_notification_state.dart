part of 'no_notification_bloc.dart';

    enum Scene {
        noNotificationScene,
    }


class NoNotificationState extends Equatable {
        final Scene currentScene;

    const NoNotificationState({
        required this.currentScene,
    });

    factory NoNotificationState.initial() => NoNotificationState(
        currentScene: Scene.noNotificationScene,
    );

    NoNotificationState copyWith({
        Scene? currentScene,
    }) {
    return NoNotificationState(
        currentScene: currentScene ?? this.currentScene,
    );
    }

@override
List<Object?> get props => [
    currentScene,
];
}
