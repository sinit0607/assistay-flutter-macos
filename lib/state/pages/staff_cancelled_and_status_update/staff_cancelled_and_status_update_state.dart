part of 'staff_cancelled_and_status_update_bloc.dart';

    enum Scene {
        staffCancelledAndStatusUpdateScene,
    }


class StaffCancelledAndStatusUpdateState extends Equatable {
        final Scene currentScene;

    const StaffCancelledAndStatusUpdateState({
        required this.currentScene,
    });

    factory StaffCancelledAndStatusUpdateState.initial() => StaffCancelledAndStatusUpdateState(
        currentScene: Scene.staffCancelledAndStatusUpdateScene,
    );

    StaffCancelledAndStatusUpdateState copyWith({
        Scene? currentScene,
    }) {
    return StaffCancelledAndStatusUpdateState(
        currentScene: currentScene ?? this.currentScene,
    );
    }

@override
List<Object?> get props => [
    currentScene,
];
}
