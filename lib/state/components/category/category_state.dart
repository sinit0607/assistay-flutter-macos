part of 'category_bloc.dart';

    enum Scene {
        categoryScene,
    }


class CategoryState extends Equatable {
        final Scene currentScene;

    const CategoryState({
        required this.currentScene,
    });

    factory CategoryState.initial() => CategoryState(
        currentScene: Scene.categoryScene,
    );

    CategoryState copyWith({
        Scene? currentScene,
    }) {
    return CategoryState(
        currentScene: currentScene ?? this.currentScene,
    );
    }

@override
List<Object?> get props => [
    currentScene,
];
}
