part of 'delete_modal_bloc.dart';

    enum Scene {
        deleteModalScene,
    }


class DeleteModalState extends Equatable {
        final Scene currentScene;
        final String deleteId;
        final String routeNameWillBeDelete;

    const DeleteModalState({
        required this.currentScene,
        required this.deleteId,
        required this.routeNameWillBeDelete,
    });

    factory DeleteModalState.initial() => DeleteModalState(
        currentScene: Scene.deleteModalScene,
        deleteId: '0',
        routeNameWillBeDelete: 'categories',
    );

    DeleteModalState copyWith({
        Scene? currentScene,
        String? deleteId,
        String? routeNameWillBeDelete,
    }) {
    return DeleteModalState(
        currentScene: currentScene ?? this.currentScene,
        deleteId: deleteId ?? this.deleteId,
        routeNameWillBeDelete: routeNameWillBeDelete ?? this.routeNameWillBeDelete,
    );
    }

@override
List<Object?> get props => [
    currentScene,
    deleteId,
    routeNameWillBeDelete,
];
}
