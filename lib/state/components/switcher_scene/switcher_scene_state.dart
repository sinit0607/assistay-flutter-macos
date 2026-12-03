part of 'switcher_scene_bloc.dart';



class SwitcherSceneState extends Equatable {
        final Map<String, dynamic> formHeaderData;
        final Map<String, dynamic> formModel;
        final Map<String, dynamic> formMetaData;
        final Map<String, dynamic> formInputData;

    const SwitcherSceneState({
        required this.formHeaderData,
        required this.formModel,
        required this.formMetaData,
        required this.formInputData,
    });

    factory SwitcherSceneState.initial() => SwitcherSceneState(
        formHeaderData: const <String, dynamic>{},
        formModel: const <String, dynamic>{'model': <String, dynamic>{'fields': <String, dynamic>{'ce36fe734fed4856': <String, dynamic>{'config': <String, dynamic>{'id': 'a', 'type': 'toggle', 'inputProps': <String, dynamic>{'autocomplete': false, 'spellcheck': false, 'autocorrect': false, 'autoFocus': false, 'readOnly': false, 'disabled': false, 'keyboardType': 'text'}}, 'validation': <String, dynamic>{'autoValidation': false, 'isValid': false, 'errors': <dynamic>[], 'rules': <dynamic>[]}, 'value': <String, dynamic>{'default': false, 'initial': false, 'current': false}}}, 'order': <dynamic>[]}, 'state': <String, dynamic>{'isDirty': false, 'isValid': false, 'touched': <String, dynamic>{}, 'errors': <String, dynamic>{}}},
        formMetaData: const <String, dynamic>{'formData': <String, dynamic>{'id': '9bdd67b5f9a24618', 'name': 'QForm', 'state': <String, dynamic>{'isSubmitted': false, 'isDirty': false, 'isValid': false, 'touched': <String, dynamic>{}, 'errors': <String, dynamic>{}}}},
        formInputData: const <String, dynamic>{'a': false},
    );

    SwitcherSceneState copyWith({
        Map<String, dynamic>? formHeaderData,
        Map<String, dynamic>? formModel,
        Map<String, dynamic>? formMetaData,
        Map<String, dynamic>? formInputData,
    }) {
    return SwitcherSceneState(
        formHeaderData: formHeaderData ?? this.formHeaderData,
        formModel: formModel ?? this.formModel,
        formMetaData: formMetaData ?? this.formMetaData,
        formInputData: formInputData ?? this.formInputData,
    );
    }

@override
List<Object?> get props => [
    formHeaderData,
    formModel,
    formMetaData,
    formInputData,
];
}
