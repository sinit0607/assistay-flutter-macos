part of 'staff_home_bloc.dart';

    enum Scene {
        staffHomeScene,
    }


class StaffHomeState extends Equatable {
        final Scene currentScene;
        final List<StaffHomeUserCategory> userCategory;
        final int notiReadCount;

    const StaffHomeState({
        required this.currentScene,
        required this.userCategory,
        required this.notiReadCount,
    });

    factory StaffHomeState.initial() => StaffHomeState(
        currentScene: Scene.staffHomeScene,
        userCategory: const [],
        notiReadCount: 0,
    );

    StaffHomeState copyWith({
        Scene? currentScene,
        List<StaffHomeUserCategory>? userCategory,
        int? notiReadCount,
    }) {
    return StaffHomeState(
        currentScene: currentScene ?? this.currentScene,
        userCategory: userCategory ?? this.userCategory,
        notiReadCount: notiReadCount ?? this.notiReadCount,
    );
    }

@override
List<Object?> get props => [
    currentScene,
    userCategory,
    notiReadCount,
];
}
