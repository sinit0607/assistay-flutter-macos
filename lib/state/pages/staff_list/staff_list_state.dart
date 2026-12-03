part of 'staff_list_bloc.dart';

    enum Scene {
        staffListScene,
    }


class StaffListState extends Equatable {
        final Scene currentScene;

    const StaffListState({
        required this.currentScene,
    });

    factory StaffListState.initial() => StaffListState(
        currentScene: Scene.staffListScene,
    );

    StaffListState copyWith({
        Scene? currentScene,
    }) {
    return StaffListState(
        currentScene: currentScene ?? this.currentScene,
    );
    }

@override
List<Object?> get props => [
    currentScene,
];
}
