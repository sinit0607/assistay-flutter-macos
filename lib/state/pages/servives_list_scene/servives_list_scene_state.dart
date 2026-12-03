part of 'servives_list_scene_bloc.dart';



class ServivesListSceneState extends Equatable {
        final Map<String, dynamic> formInputData;
        final Map<String, dynamic> formModel;
        final Map<String, dynamic> formHeaderData;
        final Map<String, dynamic> formMetaData;
        final Map<String, dynamic> formMetaDataD26b78d3e91a;
        final Map<String, dynamic> formInputData01A18C7D7EC37E81A44FA578A23EAB37;
        final Map<String, dynamic> formModel03833355ac5e;
        final Map<String, dynamic> formHeaderData8a6b9564eed5;
        final Map<String, dynamic> formInputData01A18C7DC99771679B65CCB0FA432B4E;
        final Map<String, dynamic> formMetaData68889cc4e103;
        final Map<String, dynamic> formModelD0731bede0f6;
        final Map<String, dynamic> formHeaderData08dd40da8f9e;

    const ServivesListSceneState({
        required this.formInputData,
        required this.formModel,
        required this.formHeaderData,
        required this.formMetaData,
        required this.formMetaDataD26b78d3e91a,
        required this.formInputData01A18C7D7EC37E81A44FA578A23EAB37,
        required this.formModel03833355ac5e,
        required this.formHeaderData8a6b9564eed5,
        required this.formInputData01A18C7DC99771679B65CCB0FA432B4E,
        required this.formMetaData68889cc4e103,
        required this.formModelD0731bede0f6,
        required this.formHeaderData08dd40da8f9e,
    });

    factory ServivesListSceneState.initial() => ServivesListSceneState(
        formInputData: const <String, dynamic>{'text': ''},
        formModel: const <String, dynamic>{'model': <String, dynamic>{'fields': <String, dynamic>{'ffc1acb93f5b49b6': <String, dynamic>{'config': <String, dynamic>{'id': 'text', 'type': 'text', 'inputProps': <String, dynamic>{'autocomplete': false, 'spellcheck': false, 'autocorrect': false, 'autoFocus': false, 'readOnly': false, 'disabled': false, 'keyboardType': 'text'}}, 'validation': <String, dynamic>{'autoValidation': false, 'isValid': false, 'errors': <dynamic>[], 'rules': <dynamic>[]}, 'value': <String, dynamic>{'default': '', 'initial': '', 'current': ''}}}, 'order': <dynamic>[]}, 'state': <String, dynamic>{'isDirty': false, 'isValid': false, 'touched': <String, dynamic>{}, 'errors': <String, dynamic>{}}},
        formHeaderData: const <String, dynamic>{},
        formMetaData: const <String, dynamic>{'formData': <String, dynamic>{'id': '2b1fe7294f7e4f3c', 'name': 'QForm', 'state': <String, dynamic>{'isSubmitted': false, 'isDirty': false, 'isValid': false, 'touched': <String, dynamic>{}, 'errors': <String, dynamic>{}}}},
        formMetaDataD26b78d3e91a: const <String, dynamic>{'formData': <String, dynamic>{'id': '2b1fe7294f7e4f3c', 'name': 'QForm', 'state': <String, dynamic>{'isSubmitted': false, 'isDirty': false, 'isValid': false, 'touched': <String, dynamic>{}, 'errors': <String, dynamic>{}}}},
        formInputData01A18C7D7EC37E81A44FA578A23EAB37: const <String, dynamic>{},
        formModel03833355ac5e: const <String, dynamic>{'model': <String, dynamic>{'fields': <String, dynamic>{}, 'order': <dynamic>[]}, 'state': <String, dynamic>{'isDirty': false, 'isValid': false, 'touched': <String, dynamic>{}, 'errors': <String, dynamic>{}}},
        formHeaderData8a6b9564eed5: const <String, dynamic>{},
        formInputData01A18C7DC99771679B65CCB0FA432B4E: const <String, dynamic>{'search': ''},
        formMetaData68889cc4e103: const <String, dynamic>{'formData': <String, dynamic>{'id': 'a6a6bbd121314249', 'name': 'QForm', 'state': <String, dynamic>{'isSubmitted': false, 'isDirty': false, 'isValid': false, 'touched': <String, dynamic>{}, 'errors': <String, dynamic>{}}}},
        formModelD0731bede0f6: const <String, dynamic>{'model': <String, dynamic>{'fields': <String, dynamic>{'ea7f26670cc141fa': <String, dynamic>{'config': <String, dynamic>{'id': 'search', 'type': 'text', 'inputProps': <String, dynamic>{'autocomplete': false, 'spellcheck': false, 'autocorrect': false, 'autoFocus': false, 'readOnly': false, 'disabled': false, 'keyboardType': 'text'}}, 'validation': <String, dynamic>{'autoValidation': false, 'isValid': false, 'errors': <dynamic>[], 'rules': <dynamic>[]}, 'value': <String, dynamic>{'default': '', 'initial': '', 'current': ''}}}, 'order': <dynamic>[]}, 'state': <String, dynamic>{'isDirty': false, 'isValid': false, 'touched': <String, dynamic>{}, 'errors': <String, dynamic>{}}},
        formHeaderData08dd40da8f9e: const <String, dynamic>{},
    );

    ServivesListSceneState copyWith({
        Map<String, dynamic>? formInputData,
        Map<String, dynamic>? formModel,
        Map<String, dynamic>? formHeaderData,
        Map<String, dynamic>? formMetaData,
        Map<String, dynamic>? formMetaDataD26b78d3e91a,
        Map<String, dynamic>? formInputData01A18C7D7EC37E81A44FA578A23EAB37,
        Map<String, dynamic>? formModel03833355ac5e,
        Map<String, dynamic>? formHeaderData8a6b9564eed5,
        Map<String, dynamic>? formInputData01A18C7DC99771679B65CCB0FA432B4E,
        Map<String, dynamic>? formMetaData68889cc4e103,
        Map<String, dynamic>? formModelD0731bede0f6,
        Map<String, dynamic>? formHeaderData08dd40da8f9e,
    }) {
    return ServivesListSceneState(
        formInputData: formInputData ?? this.formInputData,
        formModel: formModel ?? this.formModel,
        formHeaderData: formHeaderData ?? this.formHeaderData,
        formMetaData: formMetaData ?? this.formMetaData,
        formMetaDataD26b78d3e91a: formMetaDataD26b78d3e91a ?? this.formMetaDataD26b78d3e91a,
        formInputData01A18C7D7EC37E81A44FA578A23EAB37: formInputData01A18C7D7EC37E81A44FA578A23EAB37 ?? this.formInputData01A18C7D7EC37E81A44FA578A23EAB37,
        formModel03833355ac5e: formModel03833355ac5e ?? this.formModel03833355ac5e,
        formHeaderData8a6b9564eed5: formHeaderData8a6b9564eed5 ?? this.formHeaderData8a6b9564eed5,
        formInputData01A18C7DC99771679B65CCB0FA432B4E: formInputData01A18C7DC99771679B65CCB0FA432B4E ?? this.formInputData01A18C7DC99771679B65CCB0FA432B4E,
        formMetaData68889cc4e103: formMetaData68889cc4e103 ?? this.formMetaData68889cc4e103,
        formModelD0731bede0f6: formModelD0731bede0f6 ?? this.formModelD0731bede0f6,
        formHeaderData08dd40da8f9e: formHeaderData08dd40da8f9e ?? this.formHeaderData08dd40da8f9e,
    );
    }

@override
List<Object?> get props => [
    formInputData,
    formModel,
    formHeaderData,
    formMetaData,
    formMetaDataD26b78d3e91a,
    formInputData01A18C7D7EC37E81A44FA578A23EAB37,
    formModel03833355ac5e,
    formHeaderData8a6b9564eed5,
    formInputData01A18C7DC99771679B65CCB0FA432B4E,
    formMetaData68889cc4e103,
    formModelD0731bede0f6,
    formHeaderData08dd40da8f9e,
];
}
