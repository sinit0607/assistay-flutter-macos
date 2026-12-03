part of 'shimmer_test_bloc.dart';

    enum Scene {
        shimmerTestScene,
    }


class ShimmerTestState extends Equatable {
        final Scene currentScene;

    const ShimmerTestState({
        required this.currentScene,
    });

    factory ShimmerTestState.initial() => ShimmerTestState(
        currentScene: Scene.shimmerTestScene,
    );

    ShimmerTestState copyWith({
        Scene? currentScene,
    }) {
    return ShimmerTestState(
        currentScene: currentScene ?? this.currentScene,
    );
    }

@override
List<Object?> get props => [
    currentScene,
];
}
