part of 'form_component_bloc.dart';

    enum Scene {
        formComponentScene,
    }


class FormComponentState extends Equatable {
        final Scene currentScene;

    const FormComponentState({
        required this.currentScene,
    });

    factory FormComponentState.initial() => FormComponentState(
        currentScene: Scene.formComponentScene,
    );

    FormComponentState copyWith({
        Scene? currentScene,
    }) {
    return FormComponentState(
        currentScene: currentScene ?? this.currentScene,
    );
    }

@override
List<Object?> get props => [
    currentScene,
];
}
