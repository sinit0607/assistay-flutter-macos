part of 'tertiary_button_bloc.dart';

    enum Scene {
        tertiaryButtonScene,
    }


class TertiaryButtonState extends Equatable {
        final Scene currentScene;
        final String viewReqButton;

    const TertiaryButtonState({
        required this.currentScene,
        required this.viewReqButton,
    });

    factory TertiaryButtonState.initial() => TertiaryButtonState(
        currentScene: Scene.tertiaryButtonScene,
        viewReqButton: 'View Request',
    );

    TertiaryButtonState copyWith({
        Scene? currentScene,
        String? viewReqButton,
    }) {
    return TertiaryButtonState(
        currentScene: currentScene ?? this.currentScene,
        viewReqButton: viewReqButton ?? this.viewReqButton,
    );
    }

@override
List<Object?> get props => [
    currentScene,
    viewReqButton,
];
}
