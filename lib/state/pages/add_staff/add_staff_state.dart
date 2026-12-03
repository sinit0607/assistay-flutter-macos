part of 'add_staff_bloc.dart';

    enum Scene {
        addStaffScene,
    }


class AddStaffState extends Equatable {
        final Scene currentScene;
        final List<AddStaffSelectedCategoryChecked> selectedCategoryChecked;
        final List<AddStaffSelectedCategoryArrayObj> selectedCategoryArrayObj;
        final List<AddStaffNewCategoryListArrayObject> newCategoryListArrayObject;
        final AddStaffCategoryObj categoryObj;

    const AddStaffState({
        required this.currentScene,
        required this.selectedCategoryChecked,
        required this.selectedCategoryArrayObj,
        required this.newCategoryListArrayObject,
        required this.categoryObj,
    });

    factory AddStaffState.initial() => AddStaffState(
        currentScene: Scene.addStaffScene,
        selectedCategoryChecked: const [],
        selectedCategoryArrayObj: const [],
        newCategoryListArrayObject: const [],
        categoryObj: AddStaffCategoryObj(id: null, name: null, is_checked: null),
    );

    AddStaffState copyWith({
        Scene? currentScene,
        List<AddStaffSelectedCategoryChecked>? selectedCategoryChecked,
        List<AddStaffSelectedCategoryArrayObj>? selectedCategoryArrayObj,
        List<AddStaffNewCategoryListArrayObject>? newCategoryListArrayObject,
        AddStaffCategoryObj? categoryObj,
    }) {
    return AddStaffState(
        currentScene: currentScene ?? this.currentScene,
        selectedCategoryChecked: selectedCategoryChecked ?? this.selectedCategoryChecked,
        selectedCategoryArrayObj: selectedCategoryArrayObj ?? this.selectedCategoryArrayObj,
        newCategoryListArrayObject: newCategoryListArrayObject ?? this.newCategoryListArrayObject,
        categoryObj: categoryObj ?? this.categoryObj,
    );
    }

@override
List<Object?> get props => [
    currentScene,
    selectedCategoryChecked,
    selectedCategoryArrayObj,
    newCategoryListArrayObject,
    categoryObj,
];
}
