part of 'tan_new_demo_scene_bloc.dart';



class TanNewDemoSceneState extends Equatable {
        final List<String> list1;

    const TanNewDemoSceneState({
        required this.list1,
    });

    factory TanNewDemoSceneState.initial() => TanNewDemoSceneState(
        list1: const ['abc', 'bca', 'bcccc'],
    );

    TanNewDemoSceneState copyWith({
        List<String>? list1,
    }) {
    return TanNewDemoSceneState(
        list1: list1 ?? this.list1,
    );
    }

@override
List<Object?> get props => [
    list1,
];
}
