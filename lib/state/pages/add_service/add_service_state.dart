part of 'add_service_bloc.dart';

    enum Scene {
        addServiceScene,
    }


class AddServiceState extends Equatable {
        final Scene currentScene;

    const AddServiceState({
        required this.currentScene,
    });

    factory AddServiceState.initial() => AddServiceState(
        currentScene: Scene.addServiceScene,
    );

    AddServiceState copyWith({
        Scene? currentScene,
    }) {
    return AddServiceState(
        currentScene: currentScene ?? this.currentScene,
    );
    }

@override
List<Object?> get props => [
    currentScene,
];
}
