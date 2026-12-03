part of 'detail_staff_bloc.dart';

    enum Scene {
        detailStaffScene,
    }


class DetailStaffState extends Equatable {
        final Scene currentScene;

    const DetailStaffState({
        required this.currentScene,
    });

    factory DetailStaffState.initial() => DetailStaffState(
        currentScene: Scene.detailStaffScene,
    );

    DetailStaffState copyWith({
        Scene? currentScene,
    }) {
    return DetailStaffState(
        currentScene: currentScene ?? this.currentScene,
    );
    }

@override
List<Object?> get props => [
    currentScene,
];
}
