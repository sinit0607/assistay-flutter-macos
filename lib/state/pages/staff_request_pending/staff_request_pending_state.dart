part of 'staff_request_pending_bloc.dart';

    enum Scene {
        staffRequestDetailScene,
    }


class StaffRequestPendingState extends Equatable {
        final Scene currentScene;
        final String acceptReqBtn;

    const StaffRequestPendingState({
        required this.currentScene,
        required this.acceptReqBtn,
    });

    factory StaffRequestPendingState.initial() => StaffRequestPendingState(
        currentScene: Scene.staffRequestDetailScene,
        acceptReqBtn: 'Accept request',
    );

    StaffRequestPendingState copyWith({
        Scene? currentScene,
        String? acceptReqBtn,
    }) {
    return StaffRequestPendingState(
        currentScene: currentScene ?? this.currentScene,
        acceptReqBtn: acceptReqBtn ?? this.acceptReqBtn,
    );
    }

@override
List<Object?> get props => [
    currentScene,
    acceptReqBtn,
];
}
