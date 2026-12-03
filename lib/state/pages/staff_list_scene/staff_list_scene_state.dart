part of 'staff_list_scene_bloc.dart';



class StaffListSceneState extends Equatable {
        final Map<String, dynamic> formInputData;
        final Map<String, dynamic> formHeaderData;
        final Map<String, dynamic> formMetaData;
        final Map<String, dynamic> formModel;
        final Map<String, dynamic> formInputData01A18C868D7270B7AD49E5A618DAA8BA;
        final Map<String, dynamic> formModelDce82ce0e82a;
        final Map<String, dynamic> formHeaderDataE1a20ba0a108;
        final Map<String, dynamic> formMetaData69205c36516c;

    const StaffListSceneState({
        required this.formInputData,
        required this.formHeaderData,
        required this.formMetaData,
        required this.formModel,
        required this.formInputData01A18C868D7270B7AD49E5A618DAA8BA,
        required this.formModelDce82ce0e82a,
        required this.formHeaderDataE1a20ba0a108,
        required this.formMetaData69205c36516c,
    });

    factory StaffListSceneState.initial() => StaffListSceneState(
        formInputData: const <String, dynamic>{'text': ''},
        formHeaderData: const <String, dynamic>{},
        formMetaData: const <String, dynamic>{'formData': <String, dynamic>{'id': '9860b359930c4350', 'name': 'QForm', 'state': <String, dynamic>{'isSubmitted': false, 'isDirty': false, 'isValid': false, 'touched': <String, dynamic>{}, 'errors': <String, dynamic>{}}}},
        formModel: const <String, dynamic>{'model': <String, dynamic>{'fields': <String, dynamic>{'89624aeb042a456e': <String, dynamic>{'config': <String, dynamic>{'id': 'text', 'type': 'text', 'inputProps': <String, dynamic>{'autocomplete': false, 'spellcheck': false, 'autocorrect': false, 'autoFocus': false, 'readOnly': false, 'disabled': false, 'keyboardType': 'text'}}, 'validation': <String, dynamic>{'autoValidation': false, 'isValid': false, 'errors': <dynamic>[], 'rules': <dynamic>[]}, 'value': <String, dynamic>{'default': '', 'initial': '', 'current': ''}}}, 'order': <dynamic>[]}, 'state': <String, dynamic>{'isDirty': false, 'isValid': false, 'touched': <String, dynamic>{}, 'errors': <String, dynamic>{}}},
        formInputData01A18C868D7270B7AD49E5A618DAA8BA: const <String, dynamic>{'staff_dearch': ''},
        formModelDce82ce0e82a: const <String, dynamic>{'model': <String, dynamic>{'fields': <String, dynamic>{'4ad5ce5cb19a4fc7': <String, dynamic>{'config': <String, dynamic>{'id': 'staff_dearch', 'type': 'text', 'inputProps': <String, dynamic>{'autocomplete': false, 'spellcheck': false, 'autocorrect': false, 'autoFocus': false, 'readOnly': false, 'disabled': false, 'keyboardType': 'text'}}, 'validation': <String, dynamic>{'autoValidation': false, 'isValid': false, 'errors': <dynamic>[], 'rules': <dynamic>[]}, 'value': <String, dynamic>{'default': '', 'initial': '', 'current': ''}}}, 'order': <dynamic>[]}, 'state': <String, dynamic>{'isDirty': false, 'isValid': false, 'touched': <String, dynamic>{}, 'errors': <String, dynamic>{}}},
        formHeaderDataE1a20ba0a108: const <String, dynamic>{},
        formMetaData69205c36516c: const <String, dynamic>{'formData': <String, dynamic>{'id': 'a1d94a2575d54589', 'name': 'QForm', 'state': <String, dynamic>{'isSubmitted': false, 'isDirty': false, 'isValid': false, 'touched': <String, dynamic>{}, 'errors': <String, dynamic>{}}}},
    );

    StaffListSceneState copyWith({
        Map<String, dynamic>? formInputData,
        Map<String, dynamic>? formHeaderData,
        Map<String, dynamic>? formMetaData,
        Map<String, dynamic>? formModel,
        Map<String, dynamic>? formInputData01A18C868D7270B7AD49E5A618DAA8BA,
        Map<String, dynamic>? formModelDce82ce0e82a,
        Map<String, dynamic>? formHeaderDataE1a20ba0a108,
        Map<String, dynamic>? formMetaData69205c36516c,
    }) {
    return StaffListSceneState(
        formInputData: formInputData ?? this.formInputData,
        formHeaderData: formHeaderData ?? this.formHeaderData,
        formMetaData: formMetaData ?? this.formMetaData,
        formModel: formModel ?? this.formModel,
        formInputData01A18C868D7270B7AD49E5A618DAA8BA: formInputData01A18C868D7270B7AD49E5A618DAA8BA ?? this.formInputData01A18C868D7270B7AD49E5A618DAA8BA,
        formModelDce82ce0e82a: formModelDce82ce0e82a ?? this.formModelDce82ce0e82a,
        formHeaderDataE1a20ba0a108: formHeaderDataE1a20ba0a108 ?? this.formHeaderDataE1a20ba0a108,
        formMetaData69205c36516c: formMetaData69205c36516c ?? this.formMetaData69205c36516c,
    );
    }

@override
List<Object?> get props => [
    formInputData,
    formHeaderData,
    formMetaData,
    formModel,
    formInputData01A18C868D7270B7AD49E5A618DAA8BA,
    formModelDce82ce0e82a,
    formHeaderDataE1a20ba0a108,
    formMetaData69205c36516c,
];
}
