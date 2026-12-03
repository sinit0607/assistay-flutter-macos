part of 'add_user_bloc.dart';

    enum Scene {
        addUserScene,
    }


class AddUserState extends Equatable {
        final Scene currentScene;

    const AddUserState({
        required this.currentScene,
    });

    factory AddUserState.initial() => AddUserState(
        currentScene: Scene.addUserScene,
    );

    AddUserState copyWith({
        Scene? currentScene,
    }) {
    return AddUserState(
        currentScene: currentScene ?? this.currentScene,
    );
    }

@override
List<Object?> get props => [
    currentScene,
];
}
