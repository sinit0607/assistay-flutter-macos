part of 'edit_user_bloc.dart';

    enum Scene {
        editUserScene,
    }


class EditUserState extends Equatable {
        final Scene currentScene;

    const EditUserState({
        required this.currentScene,
    });

    factory EditUserState.initial() => EditUserState(
        currentScene: Scene.editUserScene,
    );

    EditUserState copyWith({
        Scene? currentScene,
    }) {
    return EditUserState(
        currentScene: currentScene ?? this.currentScene,
    );
    }

@override
List<Object?> get props => [
    currentScene,
];
}
