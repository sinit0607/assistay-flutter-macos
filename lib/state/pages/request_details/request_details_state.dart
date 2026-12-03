part of 'request_details_bloc.dart';

    enum Scene {
        requestDetailsScene,
    }


class RequestDetailsState extends Equatable {
        final Scene currentScene;
        final String markBtn;

    const RequestDetailsState({
        required this.currentScene,
        required this.markBtn,
    });

    factory RequestDetailsState.initial() => RequestDetailsState(
        currentScene: Scene.requestDetailsScene,
        markBtn: 'Mark as complete',
    );

    RequestDetailsState copyWith({
        Scene? currentScene,
        String? markBtn,
    }) {
    return RequestDetailsState(
        currentScene: currentScene ?? this.currentScene,
        markBtn: markBtn ?? this.markBtn,
    );
    }

@override
List<Object?> get props => [
    currentScene,
    markBtn,
];
}
