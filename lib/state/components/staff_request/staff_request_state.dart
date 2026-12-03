part of 'staff_request_bloc.dart';

    enum Scene {
        staffRequestScene,
    }


class StaffRequestState extends Equatable {
        final Scene currentScene;

    const StaffRequestState({
        required this.currentScene,
    });

    factory StaffRequestState.initial() => StaffRequestState(
        currentScene: Scene.staffRequestScene,
    );

    StaffRequestState copyWith({
        Scene? currentScene,
    }) {
    return StaffRequestState(
        currentScene: currentScene ?? this.currentScene,
    );
    }

@override
List<Object?> get props => [
    currentScene,
];
}
