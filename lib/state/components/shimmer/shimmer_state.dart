part of 'shimmer_bloc.dart';

    enum Scene {
        shimmerScene,
    }


class ShimmerState extends Equatable {
        final Scene currentScene;

    const ShimmerState({
        required this.currentScene,
    });

    factory ShimmerState.initial() => ShimmerState(
        currentScene: Scene.shimmerScene,
    );

    ShimmerState copyWith({
        Scene? currentScene,
    }) {
    return ShimmerState(
        currentScene: currentScene ?? this.currentScene,
    );
    }

@override
List<Object?> get props => [
    currentScene,
];
}
