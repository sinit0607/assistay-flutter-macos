part of 'home_scene_bloc.dart';



class HomeSceneState extends Equatable {
        final Map<String, dynamic> formHeaderData;
        final Map<String, dynamic> formMetaData;
        final Map<String, dynamic> formInputData;
        final Map<String, dynamic> formModel;
        final List<HomeSceneDefaultDropdownState> defaultDropdownState;
        final Map<String, dynamic> formInputData01A1A0A502B17527A5FDB7F4662468E2;
        final Map<String, dynamic> formHeaderData66bc660a9eee;
        final Map<String, dynamic> formModel3b4f6934c9f9;
        final Map<String, dynamic> formMetaDataE17dd900dbea;

    const HomeSceneState({
        required this.formHeaderData,
        required this.formMetaData,
        required this.formInputData,
        required this.formModel,
        required this.defaultDropdownState,
        required this.formInputData01A1A0A502B17527A5FDB7F4662468E2,
        required this.formHeaderData66bc660a9eee,
        required this.formModel3b4f6934c9f9,
        required this.formMetaDataE17dd900dbea,
    });

    factory HomeSceneState.initial() => HomeSceneState(
        formHeaderData: const <String, dynamic>{},
        formMetaData: const <String, dynamic>{'formData': <String, dynamic>{'id': 'd5efb4f84fcc4782', 'name': 'QForm', 'state': <String, dynamic>{'isSubmitted': false, 'isDirty': false, 'isValid': false, 'touched': <String, dynamic>{}, 'errors': <String, dynamic>{}}}},
        formInputData: const <String, dynamic>{'app': '', 'pin': '', 'username': ''},
        formModel: const <String, dynamic>{'model': <String, dynamic>{'fields': <String, dynamic>{'28441d867b4740f3': <String, dynamic>{'value': <String, dynamic>{'current': '', 'default': '', 'initial': ''}, 'config': <String, dynamic>{'id': 'pin', 'type': 'otp', 'inputProps': <String, dynamic>{'disabled': false, 'readOnly': false, 'autoFocus': true, 'spellcheck': false, 'autocorrect': false, 'autocomplete': false, 'keyboardType': 'text'}}, 'validation': <String, dynamic>{'isValid': false, 'autoValidation': false}}, '4cd97e3acd3e43c4': <String, dynamic>{'value': <String, dynamic>{'current': '', 'default': '', 'initial': ''}, 'config': <String, dynamic>{'id': 'username', 'type': 'email', 'inputProps': <String, dynamic>{'disabled': false, 'readOnly': false, 'autoFocus': true, 'spellcheck': false, 'autocorrect': false, 'autocomplete': false, 'keyboardType': 'text'}}, 'validation': <String, dynamic>{'rules': <dynamic>[<String, dynamic>{'uid': '1793199413194000', 'type': 'required', 'value': true, 'message': 'username is required'}], 'isValid': false, 'autoValidation': true}}, 'b02f409153334bac': <String, dynamic>{'value': <String, dynamic>{'current': '', 'default': '', 'initial': ''}, 'config': <String, dynamic>{'id': 'app', 'type': 'dropdown', 'inputProps': <String, dynamic>{'disabled': false, 'readOnly': false, 'autoFocus': false, 'spellcheck': false, 'autocorrect': false, 'autocomplete': false, 'keyboardType': 'text'}}, 'validation': <String, dynamic>{'isValid': false, 'autoValidation': false}}}}},
        defaultDropdownState: const [HomeSceneDefaultDropdownState(value: '1', key: 'Option 1'), HomeSceneDefaultDropdownState(value: '2', key: 'Option 2')],
        formInputData01A1A0A502B17527A5FDB7F4662468E2: const <String, dynamic>{'text': '', 'textarea': ''},
        formHeaderData66bc660a9eee: const <String, dynamic>{},
        formModel3b4f6934c9f9: const <String, dynamic>{'model': <String, dynamic>{'fields': <String, dynamic>{'c920f089640a4cdd': <String, dynamic>{'config': <String, dynamic>{'id': 'text', 'type': 'text', 'inputProps': <String, dynamic>{'autocomplete': false, 'spellcheck': false, 'autocorrect': false, 'autoFocus': false, 'readOnly': false, 'disabled': false, 'keyboardType': 'text'}}, 'validation': <String, dynamic>{'autoValidation': false, 'isValid': false, 'errors': <dynamic>[], 'rules': <dynamic>[]}, 'value': <String, dynamic>{'default': '', 'initial': '', 'current': ''}}, 'a1198b2ee4f74326': <String, dynamic>{'config': <String, dynamic>{'id': 'text_copy', 'type': 'text', 'inputProps': <String, dynamic>{'autocomplete': false, 'spellcheck': false, 'autocorrect': false, 'autoFocus': false, 'readOnly': false, 'disabled': false, 'keyboardType': 'text'}}, 'validation': <String, dynamic>{'autoValidation': false, 'isValid': false, 'errors': <dynamic>[], 'rules': <dynamic>[]}, 'value': <String, dynamic>{'default': '', 'initial': '', 'current': ''}}, '837ecdeb83d6412c': <String, dynamic>{'config': <String, dynamic>{'id': 'text_copy1', 'type': 'text', 'inputProps': <String, dynamic>{'autocomplete': false, 'spellcheck': false, 'autocorrect': false, 'autoFocus': false, 'readOnly': false, 'disabled': false, 'keyboardType': 'text'}}, 'validation': <String, dynamic>{'autoValidation': false, 'isValid': false, 'errors': <dynamic>[], 'rules': <dynamic>[]}, 'value': <String, dynamic>{'default': '', 'initial': '', 'current': ''}}, 'ab33b355591649dd': <String, dynamic>{'config': <String, dynamic>{'id': 'textarea', 'type': 'textarea', 'inputProps': <String, dynamic>{'autocomplete': false, 'spellcheck': false, 'autocorrect': false, 'autoFocus': false, 'readOnly': false, 'disabled': false, 'keyboardType': 'text'}}, 'validation': <String, dynamic>{'autoValidation': false, 'isValid': false, 'errors': <dynamic>[], 'rules': <dynamic>[]}, 'value': <String, dynamic>{'default': '', 'initial': '', 'current': ''}}}, 'order': <dynamic>[]}, 'state': <String, dynamic>{'isDirty': false, 'isValid': false, 'touched': <String, dynamic>{}, 'errors': <String, dynamic>{}}},
        formMetaDataE17dd900dbea: const <String, dynamic>{'formData': <String, dynamic>{'id': '8647741e9efa4dee', 'name': 'QForm', 'state': <String, dynamic>{'isSubmitted': false, 'isDirty': false, 'isValid': false, 'touched': <String, dynamic>{}, 'errors': <String, dynamic>{}}}},
    );

    HomeSceneState copyWith({
        Map<String, dynamic>? formHeaderData,
        Map<String, dynamic>? formMetaData,
        Map<String, dynamic>? formInputData,
        Map<String, dynamic>? formModel,
        List<HomeSceneDefaultDropdownState>? defaultDropdownState,
        Map<String, dynamic>? formInputData01A1A0A502B17527A5FDB7F4662468E2,
        Map<String, dynamic>? formHeaderData66bc660a9eee,
        Map<String, dynamic>? formModel3b4f6934c9f9,
        Map<String, dynamic>? formMetaDataE17dd900dbea,
    }) {
    return HomeSceneState(
        formHeaderData: formHeaderData ?? this.formHeaderData,
        formMetaData: formMetaData ?? this.formMetaData,
        formInputData: formInputData ?? this.formInputData,
        formModel: formModel ?? this.formModel,
        defaultDropdownState: defaultDropdownState ?? this.defaultDropdownState,
        formInputData01A1A0A502B17527A5FDB7F4662468E2: formInputData01A1A0A502B17527A5FDB7F4662468E2 ?? this.formInputData01A1A0A502B17527A5FDB7F4662468E2,
        formHeaderData66bc660a9eee: formHeaderData66bc660a9eee ?? this.formHeaderData66bc660a9eee,
        formModel3b4f6934c9f9: formModel3b4f6934c9f9 ?? this.formModel3b4f6934c9f9,
        formMetaDataE17dd900dbea: formMetaDataE17dd900dbea ?? this.formMetaDataE17dd900dbea,
    );
    }

@override
List<Object?> get props => [
    formHeaderData,
    formMetaData,
    formInputData,
    formModel,
    defaultDropdownState,
    formInputData01A1A0A502B17527A5FDB7F4662468E2,
    formHeaderData66bc660a9eee,
    formModel3b4f6934c9f9,
    formMetaDataE17dd900dbea,
];
}
