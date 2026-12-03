part of 'all_request_new_scene_bloc.dart';



class AllRequestNewSceneState extends Equatable {
        final List<String> allRequest;
        final Map<String, dynamic> formInputData;
        final Map<String, dynamic> formModel;
        final Map<String, dynamic> formMetaData;
        final Map<String, dynamic> formHeaderData;
        final Map<String, dynamic> formInputData01A1E903DBCF7195B68264A8E5BD12F5;
        final Map<String, dynamic> formMetaData1c15bd9a4442;
        final Map<String, dynamic> formModel460632e0ab2c;
        final Map<String, dynamic> formHeaderDataD937419d7c3a;

    const AllRequestNewSceneState({
        required this.allRequest,
        required this.formInputData,
        required this.formModel,
        required this.formMetaData,
        required this.formHeaderData,
        required this.formInputData01A1E903DBCF7195B68264A8E5BD12F5,
        required this.formMetaData1c15bd9a4442,
        required this.formModel460632e0ab2c,
        required this.formHeaderDataD937419d7c3a,
    });

    factory AllRequestNewSceneState.initial() => AllRequestNewSceneState(
        allRequest: const ['All', 'Pending', 'Accepted', 'Completed', 'Cancelled'],
        formInputData: const <String, dynamic>{'text': ''},
        formModel: const <String, dynamic>{'model': <String, dynamic>{'fields': <String, dynamic>{'c7fef27b31a948bb': <String, dynamic>{'config': <String, dynamic>{'id': 'text', 'type': 'text', 'inputProps': <String, dynamic>{'autocomplete': false, 'spellcheck': false, 'autocorrect': false, 'autoFocus': false, 'readOnly': false, 'disabled': false, 'keyboardType': 'text'}}, 'validation': <String, dynamic>{'autoValidation': false, 'isValid': false, 'errors': <dynamic>[], 'rules': <dynamic>[]}, 'value': <String, dynamic>{'default': '', 'initial': '', 'current': ''}}}, 'order': <dynamic>[]}, 'state': <String, dynamic>{'isDirty': false, 'isValid': false, 'touched': <String, dynamic>{}, 'errors': <String, dynamic>{}}},
        formMetaData: const <String, dynamic>{'formData': <String, dynamic>{'id': 'f37c816efac74dd3', 'name': 'QForm', 'state': <String, dynamic>{'isSubmitted': false, 'isDirty': false, 'isValid': false, 'touched': <String, dynamic>{}, 'errors': <String, dynamic>{}}}},
        formHeaderData: const <String, dynamic>{},
        formInputData01A1E903DBCF7195B68264A8E5BD12F5: const <String, dynamic>{'text': ''},
        formMetaData1c15bd9a4442: const <String, dynamic>{'formData': <String, dynamic>{'id': '21ae96efe1f041f5', 'name': 'QForm', 'state': <String, dynamic>{'isSubmitted': false, 'isDirty': false, 'isValid': false, 'touched': <String, dynamic>{}, 'errors': <String, dynamic>{}}}},
        formModel460632e0ab2c: const <String, dynamic>{'model': <String, dynamic>{'fields': <String, dynamic>{'66e646bd6aa54d02': <String, dynamic>{'config': <String, dynamic>{'id': 'text', 'type': 'text', 'inputProps': <String, dynamic>{'autocomplete': false, 'spellcheck': false, 'autocorrect': false, 'autoFocus': false, 'readOnly': false, 'disabled': false, 'keyboardType': 'text'}}, 'validation': <String, dynamic>{'autoValidation': false, 'isValid': false, 'errors': <dynamic>[], 'rules': <dynamic>[]}, 'value': <String, dynamic>{'default': '', 'initial': '', 'current': ''}}}, 'order': <dynamic>[]}, 'state': <String, dynamic>{'isDirty': false, 'isValid': false, 'touched': <String, dynamic>{}, 'errors': <String, dynamic>{}}},
        formHeaderDataD937419d7c3a: const <String, dynamic>{},
    );

    AllRequestNewSceneState copyWith({
        List<String>? allRequest,
        Map<String, dynamic>? formInputData,
        Map<String, dynamic>? formModel,
        Map<String, dynamic>? formMetaData,
        Map<String, dynamic>? formHeaderData,
        Map<String, dynamic>? formInputData01A1E903DBCF7195B68264A8E5BD12F5,
        Map<String, dynamic>? formMetaData1c15bd9a4442,
        Map<String, dynamic>? formModel460632e0ab2c,
        Map<String, dynamic>? formHeaderDataD937419d7c3a,
    }) {
    return AllRequestNewSceneState(
        allRequest: allRequest ?? this.allRequest,
        formInputData: formInputData ?? this.formInputData,
        formModel: formModel ?? this.formModel,
        formMetaData: formMetaData ?? this.formMetaData,
        formHeaderData: formHeaderData ?? this.formHeaderData,
        formInputData01A1E903DBCF7195B68264A8E5BD12F5: formInputData01A1E903DBCF7195B68264A8E5BD12F5 ?? this.formInputData01A1E903DBCF7195B68264A8E5BD12F5,
        formMetaData1c15bd9a4442: formMetaData1c15bd9a4442 ?? this.formMetaData1c15bd9a4442,
        formModel460632e0ab2c: formModel460632e0ab2c ?? this.formModel460632e0ab2c,
        formHeaderDataD937419d7c3a: formHeaderDataD937419d7c3a ?? this.formHeaderDataD937419d7c3a,
    );
    }

@override
List<Object?> get props => [
    allRequest,
    formInputData,
    formModel,
    formMetaData,
    formHeaderData,
    formInputData01A1E903DBCF7195B68264A8E5BD12F5,
    formMetaData1c15bd9a4442,
    formModel460632e0ab2c,
    formHeaderDataD937419d7c3a,
];
}
