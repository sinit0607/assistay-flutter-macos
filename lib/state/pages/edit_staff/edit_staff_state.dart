part of 'edit_staff_bloc.dart';

    enum Scene {
        editStaffScene,
    }


class EditStaffState extends Equatable {
        final Scene currentScene;
        final List<EditStaffSelectedCategoryIds> selectedCategoryIds;
        final EditStaffCategoryObj categoryObj;
        final EditStaffTmpCatObj tmpCatObj;

    const EditStaffState({
        required this.currentScene,
        required this.selectedCategoryIds,
        required this.categoryObj,
        required this.tmpCatObj,
    });

    factory EditStaffState.initial() => EditStaffState(
        currentScene: Scene.editStaffScene,
        selectedCategoryIds: const [],
        categoryObj: EditStaffCategoryObj(id: null, name: null, is_checked: null),
        tmpCatObj: EditStaffTmpCatObj(category_id: null, name: null, id: null),
    );

    EditStaffState copyWith({
        Scene? currentScene,
        List<EditStaffSelectedCategoryIds>? selectedCategoryIds,
        EditStaffCategoryObj? categoryObj,
        EditStaffTmpCatObj? tmpCatObj,
    }) {
    return EditStaffState(
        currentScene: currentScene ?? this.currentScene,
        selectedCategoryIds: selectedCategoryIds ?? this.selectedCategoryIds,
        categoryObj: categoryObj ?? this.categoryObj,
        tmpCatObj: tmpCatObj ?? this.tmpCatObj,
    );
    }

@override
List<Object?> get props => [
    currentScene,
    selectedCategoryIds,
    categoryObj,
    tmpCatObj,
];
}
