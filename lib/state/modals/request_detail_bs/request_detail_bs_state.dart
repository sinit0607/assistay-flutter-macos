part of 'request_detail_bs_bloc.dart';

    enum Scene {
        requestDetailBSScene,
    }


class RequestDetailBSState extends Equatable {
        final Scene currentScene;

    const RequestDetailBSState({
        required this.currentScene,
    });

    factory RequestDetailBSState.initial() => RequestDetailBSState(
        currentScene: Scene.requestDetailBSScene,
    );

    RequestDetailBSState copyWith({
        Scene? currentScene,
    }) {
    return RequestDetailBSState(
        currentScene: currentScene ?? this.currentScene,
    );
    }

@override
List<Object?> get props => [
    currentScene,
];
}
