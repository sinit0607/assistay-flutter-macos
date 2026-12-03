part of 'header_bloc.dart';

    enum Scene {
        headerScene,
    }


class HeaderState extends Equatable {
        final Scene currentScene;

    const HeaderState({
        required this.currentScene,
    });

    factory HeaderState.initial() => HeaderState(
        currentScene: Scene.headerScene,
    );

    HeaderState copyWith({
        Scene? currentScene,
    }) {
    return HeaderState(
        currentScene: currentScene ?? this.currentScene,
    );
    }

@override
List<Object?> get props => [
    currentScene,
];
}
