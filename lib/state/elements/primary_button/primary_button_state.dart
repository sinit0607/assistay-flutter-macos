part of 'primary_button_bloc.dart';

    enum Scene {
        primaryButtonScene,
    }


class PrimaryButtonState extends Equatable {
        final Scene currentScene;
        final String primaryButtonName;

    const PrimaryButtonState({
        required this.currentScene,
        required this.primaryButtonName,
    });

    factory PrimaryButtonState.initial() => PrimaryButtonState(
        currentScene: Scene.primaryButtonScene,
        primaryButtonName: 'Submit',
    );

    PrimaryButtonState copyWith({
        Scene? currentScene,
        String? primaryButtonName,
    }) {
    return PrimaryButtonState(
        currentScene: currentScene ?? this.currentScene,
        primaryButtonName: primaryButtonName ?? this.primaryButtonName,
    );
    }

@override
List<Object?> get props => [
    currentScene,
    primaryButtonName,
];
}
