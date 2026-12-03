part of 'staff_category_listing_bloc.dart';

    enum Scene {
        staffCategoryListingScene,
    }


class StaffCategoryListingState extends Equatable {
        final Scene currentScene;
        final List<StuffListCategories> stuffListCategories;

    const StaffCategoryListingState({
        required this.currentScene,
        required this.stuffListCategories,
    });

    factory StaffCategoryListingState.initial() => StaffCategoryListingState(
        currentScene: Scene.staffCategoryListingScene,
        stuffListCategories: const [StuffListCategories(category_id: 6, name: 'Maintenance', icon: 'build', color: '#546E7A')],
    );

    StaffCategoryListingState copyWith({
        Scene? currentScene,
        List<StuffListCategories>? stuffListCategories,
    }) {
    return StaffCategoryListingState(
        currentScene: currentScene ?? this.currentScene,
        stuffListCategories: stuffListCategories ?? this.stuffListCategories,
    );
    }

@override
List<Object?> get props => [
    currentScene,
    stuffListCategories,
];
}
