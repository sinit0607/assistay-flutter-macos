part of 'noti_pill_bloc.dart';

    enum Scene {
        notiPillScene,
    }


class NotiPillState extends Equatable {
        final Scene currentScene;

    const NotiPillState({
        required this.currentScene,
    });

    factory NotiPillState.initial() => NotiPillState(
        currentScene: Scene.notiPillScene,
    );

    NotiPillState copyWith({
        Scene? currentScene,
    }) {
    return NotiPillState(
        currentScene: currentScene ?? this.currentScene,
    );
    }

@override
List<Object?> get props => [
    currentScene,
];
}
