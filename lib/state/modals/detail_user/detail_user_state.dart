part of 'detail_user_bloc.dart';

    enum Scene {
        detailUserScene,
    }


class DetailUserState extends Equatable {
        final Scene currentScene;

    const DetailUserState({
        required this.currentScene,
    });

    factory DetailUserState.initial() => DetailUserState(
        currentScene: Scene.detailUserScene,
    );

    DetailUserState copyWith({
        Scene? currentScene,
    }) {
    return DetailUserState(
        currentScene: currentScene ?? this.currentScene,
    );
    }

@override
List<Object?> get props => [
    currentScene,
];
}
