part of 'staff_home_scene_bloc.dart';



class StaffHomeSceneState extends Equatable {
        final List<StaffHomeSceneUserCat> userCat;

    const StaffHomeSceneState({
        required this.userCat,
    });

    factory StaffHomeSceneState.initial() => StaffHomeSceneState(
        userCat: const [],
    );

    StaffHomeSceneState copyWith({
        List<StaffHomeSceneUserCat>? userCat,
    }) {
    return StaffHomeSceneState(
        userCat: userCat ?? this.userCat,
    );
    }

@override
List<Object?> get props => [
    userCat,
];
}
