part of 'add_user_scene_bloc.dart';



class AddUserSceneState extends Equatable {
        final Map<String, dynamic> formInputData;
        final Map<String, dynamic> formHeaderData;
        final Map<String, dynamic> formModel;
        final Map<String, dynamic> formMetaData;
        final Map<String, dynamic> formModel0594adb7127e;
        final Map<String, dynamic> formInputData01A19CC49DE474D6A0F3268FCA3F1895;
        final Map<String, dynamic> formMetaDataBd53fb899e51;
        final Map<String, dynamic> formHeaderDataE6038e34d74c;
        final Map<String, dynamic> formInputData01A19C60E1ED76E3BDF43D7F75EC659E;
        final Map<String, dynamic> formHeaderData0daaddf3328e;
        final Map<String, dynamic> formMetaDataAafde57e50a9;
        final Map<String, dynamic> formModel0f09547bd9a5;
        final List<AddUserSceneDefaultDropdownState> defaultDropdownState;
        final List<AddUserSceneDefaultDropdownState> defaultDropdownState01A1A0EE48417BD1AB8717449DF32F6E;
        final List<AddUserSceneDefaultDropdownState> defaultDropdownState01A1A0EED849756AB08B6AE965A201B1;
        final List<AddUserSceneDefaultDropdownState> defaultDropdownState01A1A107D99B780BBBBF61F9EA5A9CE8;
        final Map<String, dynamic> formMetaDataA189d77247a8;
        final Map<String, dynamic> formInputData01A1A1A3A59F703B8D7AAF374599F105;
        final Map<String, dynamic> formHeaderData496cbd01466c;
        final Map<String, dynamic> formModel9f74fc3386c9;

    const AddUserSceneState({
        required this.formInputData,
        required this.formHeaderData,
        required this.formModel,
        required this.formMetaData,
        required this.formModel0594adb7127e,
        required this.formInputData01A19CC49DE474D6A0F3268FCA3F1895,
        required this.formMetaDataBd53fb899e51,
        required this.formHeaderDataE6038e34d74c,
        required this.formInputData01A19C60E1ED76E3BDF43D7F75EC659E,
        required this.formHeaderData0daaddf3328e,
        required this.formMetaDataAafde57e50a9,
        required this.formModel0f09547bd9a5,
        required this.defaultDropdownState,
        required this.defaultDropdownState01A1A0EE48417BD1AB8717449DF32F6E,
        required this.defaultDropdownState01A1A0EED849756AB08B6AE965A201B1,
        required this.defaultDropdownState01A1A107D99B780BBBBF61F9EA5A9CE8,
        required this.formMetaDataA189d77247a8,
        required this.formInputData01A1A1A3A59F703B8D7AAF374599F105,
        required this.formHeaderData496cbd01466c,
        required this.formModel9f74fc3386c9,
    });

    factory AddUserSceneState.initial() => AddUserSceneState(
        formInputData: const <String, dynamic>{'text_copy1': '', 'text_copy2': ''},
        formHeaderData: const <String, dynamic>{},
        formModel: const <String, dynamic>{'state': <String, dynamic>{'isDirty': false, 'isValid': false}, 'model': <String, dynamic>{'fields': <String, dynamic>{'66b39c15dc884d42': <String, dynamic>{'config': <String, dynamic>{'id': 'text_copy1', 'type': 'text', 'inputProps': <String, dynamic>{'autocomplete': false, 'spellcheck': false, 'autocorrect': false, 'autoFocus': false, 'readOnly': false, 'disabled': false, 'keyboardType': 'text'}}, 'validation': <String, dynamic>{'autoValidation': false, 'isValid': false, 'errors': <dynamic>[], 'rules': <dynamic>[]}, 'value': <String, dynamic>{'default': '', 'initial': '', 'current': ''}}, '9e690b375c9f4f8f': <String, dynamic>{'config': <String, dynamic>{'id': 'text_copy2', 'type': 'text', 'inputProps': <String, dynamic>{'autocomplete': false, 'spellcheck': false, 'autocorrect': false, 'autoFocus': false, 'readOnly': false, 'disabled': false, 'keyboardType': 'text'}}, 'validation': <String, dynamic>{'autoValidation': false, 'isValid': false, 'errors': <dynamic>[], 'rules': <dynamic>[]}, 'value': <String, dynamic>{'default': '', 'initial': '', 'current': ''}}}}},
        formMetaData: const <String, dynamic>{'formData': <String, dynamic>{'id': 'e94851a590ee42e4', 'name': 'QForm', 'state': <String, dynamic>{'isSubmitted': false, 'isDirty': false, 'isValid': false, 'touched': <String, dynamic>{}, 'errors': <String, dynamic>{}}}},
        formModel0594adb7127e: const <String, dynamic>{'model': <String, dynamic>{'fields': <String, dynamic>{'32b3de8c5d634c92': <String, dynamic>{'config': <String, dynamic>{'id': 'text', 'type': 'text', 'inputProps': <String, dynamic>{'autocomplete': false, 'spellcheck': false, 'autocorrect': false, 'autoFocus': false, 'readOnly': false, 'disabled': false, 'keyboardType': 'text'}}, 'validation': <String, dynamic>{'autoValidation': false, 'isValid': false, 'errors': <dynamic>[], 'rules': <dynamic>[]}, 'value': <String, dynamic>{'default': '', 'initial': '', 'current': ''}}, '4ea51d6b84354e15': <String, dynamic>{'config': <String, dynamic>{'id': 'text_copy', 'type': 'text', 'inputProps': <String, dynamic>{'autocomplete': false, 'spellcheck': false, 'autocorrect': false, 'autoFocus': false, 'readOnly': false, 'disabled': false, 'keyboardType': 'text'}}, 'validation': <String, dynamic>{'autoValidation': false, 'isValid': false, 'errors': <dynamic>[], 'rules': <dynamic>[]}, 'value': <String, dynamic>{'default': '', 'initial': '', 'current': ''}}, 'ad2d1bd6cb714c19': <String, dynamic>{'config': <String, dynamic>{'id': 'text_copy1', 'type': 'text', 'inputProps': <String, dynamic>{'autocomplete': false, 'spellcheck': false, 'autocorrect': false, 'autoFocus': false, 'readOnly': false, 'disabled': false, 'keyboardType': 'text'}}, 'validation': <String, dynamic>{'autoValidation': false, 'isValid': false, 'errors': <dynamic>[], 'rules': <dynamic>[]}, 'value': <String, dynamic>{'default': '', 'initial': '', 'current': ''}}, 'db22fe1d48cc4f04': <String, dynamic>{'config': <String, dynamic>{'id': 'text_copy2', 'type': 'text', 'inputProps': <String, dynamic>{'autocomplete': false, 'spellcheck': false, 'autocorrect': false, 'autoFocus': false, 'readOnly': false, 'disabled': false, 'keyboardType': 'text'}}, 'validation': <String, dynamic>{'autoValidation': false, 'isValid': false, 'errors': <dynamic>[], 'rules': <dynamic>[]}, 'value': <String, dynamic>{'default': '', 'initial': '', 'current': ''}}}, 'order': <dynamic>[]}, 'state': <String, dynamic>{'isDirty': false, 'isValid': false, 'touched': <String, dynamic>{}, 'errors': <String, dynamic>{}}},
        formInputData01A19CC49DE474D6A0F3268FCA3F1895: const <String, dynamic>{'text': ''},
        formMetaDataBd53fb899e51: const <String, dynamic>{'formData': <String, dynamic>{'id': 'e94851a590ee42e4', 'name': 'QForm', 'state': <String, dynamic>{'isSubmitted': false, 'isDirty': false, 'isValid': false, 'touched': <String, dynamic>{}, 'errors': <String, dynamic>{}}}},
        formHeaderDataE6038e34d74c: const <String, dynamic>{},
        formInputData01A19C60E1ED76E3BDF43D7F75EC659E: const <String, dynamic>{'text': ''},
        formHeaderData0daaddf3328e: const <String, dynamic>{},
        formMetaDataAafde57e50a9: const <String, dynamic>{'formData': <String, dynamic>{'id': 'be8d847990ae408a', 'name': 'QForm', 'state': <String, dynamic>{'isSubmitted': false, 'isDirty': false, 'isValid': false, 'touched': <String, dynamic>{}, 'errors': <String, dynamic>{}}}},
        formModel0f09547bd9a5: const <String, dynamic>{'model': <String, dynamic>{'fields': <String, dynamic>{'32b3de8c5d634c92': <String, dynamic>{'config': <String, dynamic>{'id': 'text', 'type': 'text', 'inputProps': <String, dynamic>{'autocomplete': false, 'spellcheck': false, 'autocorrect': false, 'autoFocus': false, 'readOnly': false, 'disabled': false, 'keyboardType': 'text'}}, 'validation': <String, dynamic>{'autoValidation': false, 'isValid': false, 'errors': <dynamic>[], 'rules': <dynamic>[]}, 'value': <String, dynamic>{'default': '', 'initial': '', 'current': ''}}, '4ea51d6b84354e15': <String, dynamic>{'config': <String, dynamic>{'id': 'text_copy', 'type': 'text', 'inputProps': <String, dynamic>{'autocomplete': false, 'spellcheck': false, 'autocorrect': false, 'autoFocus': false, 'readOnly': false, 'disabled': false, 'keyboardType': 'text'}}, 'validation': <String, dynamic>{'autoValidation': false, 'isValid': false, 'errors': <dynamic>[], 'rules': <dynamic>[]}, 'value': <String, dynamic>{'default': '', 'initial': '', 'current': ''}}, '66b39c15dc884d42': <String, dynamic>{'config': <String, dynamic>{'id': 'text_copy1', 'type': 'text', 'inputProps': <String, dynamic>{'autocomplete': false, 'spellcheck': false, 'autocorrect': false, 'autoFocus': false, 'readOnly': false, 'disabled': false, 'keyboardType': 'text'}}, 'validation': <String, dynamic>{'autoValidation': false, 'isValid': false, 'errors': <dynamic>[], 'rules': <dynamic>[]}, 'value': <String, dynamic>{'default': '', 'initial': '', 'current': ''}}, 'ad2d1bd6cb714c19': <String, dynamic>{'config': <String, dynamic>{'id': 'text_copy2', 'type': 'text', 'inputProps': <String, dynamic>{'autocomplete': false, 'spellcheck': false, 'autocorrect': false, 'autoFocus': false, 'readOnly': false, 'disabled': false, 'keyboardType': 'text'}}, 'validation': <String, dynamic>{'autoValidation': false, 'isValid': false, 'errors': <dynamic>[], 'rules': <dynamic>[]}, 'value': <String, dynamic>{'default': '', 'initial': '', 'current': ''}}, 'db22fe1d48cc4f04': <String, dynamic>{'config': <String, dynamic>{'id': 'text_copy3', 'type': 'text', 'inputProps': <String, dynamic>{'autocomplete': false, 'spellcheck': false, 'autocorrect': false, 'autoFocus': false, 'readOnly': false, 'disabled': false, 'keyboardType': 'text'}}, 'validation': <String, dynamic>{'autoValidation': false, 'isValid': false, 'errors': <dynamic>[], 'rules': <dynamic>[]}, 'value': <String, dynamic>{'default': '', 'initial': '', 'current': ''}}}, 'order': <dynamic>[]}, 'state': <String, dynamic>{'isDirty': false, 'isValid': false, 'touched': <String, dynamic>{}, 'errors': <String, dynamic>{}}},
        defaultDropdownState: const [AddUserSceneDefaultDropdownState(key: 'User', value: 'user'), AddUserSceneDefaultDropdownState(key: 'Staff', value: 'staff'), AddUserSceneDefaultDropdownState(key: 'Admin', value: 'admin')],
        defaultDropdownState01A1A0EE48417BD1AB8717449DF32F6E: const [AddUserSceneDefaultDropdownState(value: '1', key: 'Option 1'), AddUserSceneDefaultDropdownState(value: '2', key: 'Option 2')],
        defaultDropdownState01A1A0EED849756AB08B6AE965A201B1: const [AddUserSceneDefaultDropdownState(key: 'Admin', value: 'admin'), AddUserSceneDefaultDropdownState(key: 'Staff', value: 'staff'), AddUserSceneDefaultDropdownState(key: 'User', value: 'user')],
        defaultDropdownState01A1A107D99B780BBBBF61F9EA5A9CE8: const [AddUserSceneDefaultDropdownState(key: 'User', value: 'user'), AddUserSceneDefaultDropdownState(key: 'Admin', value: 'admin')],
        formMetaDataA189d77247a8: const <String, dynamic>{'formData': <String, dynamic>{'id': '6535c92aa56c4915', 'name': 'QForm', 'state': <String, dynamic>{'isSubmitted': false, 'isDirty': false, 'isValid': false, 'touched': <String, dynamic>{}, 'errors': <String, dynamic>{}}}},
        formInputData01A1A1A3A59F703B8D7AAF374599F105: const <String, dynamic>{'username': '', 'pin': '', 'displayname': '', 'phone': '', 'role': ''},
        formHeaderData496cbd01466c: const <String, dynamic>{},
        formModel9f74fc3386c9: const <String, dynamic>{'model': <String, dynamic>{'fields': <String, dynamic>{'c57ffe7747154338': <String, dynamic>{'config': <String, dynamic>{'id': 'username', 'type': 'text', 'inputProps': <String, dynamic>{'autocomplete': false, 'spellcheck': false, 'autocorrect': false, 'autoFocus': false, 'readOnly': false, 'disabled': false, 'keyboardType': 'text'}}, 'validation': <String, dynamic>{'autoValidation': false, 'isValid': false, 'errors': <dynamic>[], 'rules': <dynamic>[<String, dynamic>{'type': 'required', 'value': true, 'message': 'Enter a username', 'uid': '1794824336913000'}]}, 'value': <String, dynamic>{'default': '', 'initial': '', 'current': ''}}, '16c11f64fb9d4b0a': <String, dynamic>{'config': <String, dynamic>{'id': 'pin', 'type': 'number', 'inputProps': <String, dynamic>{'autocomplete': false, 'spellcheck': false, 'autocorrect': false, 'autoFocus': false, 'readOnly': false, 'disabled': false, 'keyboardType': 'text'}}, 'validation': <String, dynamic>{'autoValidation': false, 'isValid': false, 'errors': <dynamic>[], 'rules': <dynamic>[<String, dynamic>{'type': 'maxLength', 'value': 6, 'message': 'PIN must be 6 digits', 'uid': '1795506731749000'}]}, 'value': <String, dynamic>{'default': '', 'initial': '', 'current': ''}}, '5510f9371d894f5d': <String, dynamic>{'config': <String, dynamic>{'id': 'displayname', 'type': 'text', 'inputProps': <String, dynamic>{'autocomplete': false, 'spellcheck': false, 'autocorrect': false, 'autoFocus': false, 'readOnly': false, 'disabled': false, 'keyboardType': 'text'}}, 'validation': <String, dynamic>{'autoValidation': false, 'isValid': false, 'errors': <dynamic>[], 'rules': <dynamic>[<String, dynamic>{'type': 'required', 'value': true, 'message': 'Enter a display name', 'uid': '1794824385040000'}]}, 'value': <String, dynamic>{'default': '', 'initial': '', 'current': ''}}, '209da76a8ace461e': <String, dynamic>{'config': <String, dynamic>{'id': 'phone', 'type': 'number', 'inputProps': <String, dynamic>{'autocomplete': false, 'spellcheck': false, 'autocorrect': false, 'autoFocus': false, 'readOnly': false, 'disabled': false, 'keyboardType': 'text'}}, 'validation': <String, dynamic>{'autoValidation': false, 'isValid': false, 'errors': <dynamic>[], 'rules': <dynamic>[<String, dynamic>{'type': 'required', 'value': true, 'message': 'Enter a phone number', 'uid': '1794824407405000'}]}, 'value': <String, dynamic>{'default': '', 'initial': '', 'current': ''}}, '813a702f3dec4a11': <String, dynamic>{'config': <String, dynamic>{'id': 'role', 'type': 'dropdown', 'inputProps': <String, dynamic>{'autocomplete': false, 'spellcheck': false, 'autocorrect': false, 'autoFocus': false, 'readOnly': false, 'disabled': false, 'keyboardType': 'text'}}, 'validation': <String, dynamic>{'autoValidation': false, 'isValid': false, 'errors': <dynamic>[], 'rules': <dynamic>[<String, dynamic>{'type': 'required', 'value': true, 'message': 'Select a role', 'uid': '1794824432619000'}]}, 'value': <String, dynamic>{'default': '', 'initial': '', 'current': ''}}}, 'order': <dynamic>[]}, 'state': <String, dynamic>{'isDirty': false, 'isValid': false, 'touched': <String, dynamic>{}, 'errors': <String, dynamic>{}}},
    );

    AddUserSceneState copyWith({
        Map<String, dynamic>? formInputData,
        Map<String, dynamic>? formHeaderData,
        Map<String, dynamic>? formModel,
        Map<String, dynamic>? formMetaData,
        Map<String, dynamic>? formModel0594adb7127e,
        Map<String, dynamic>? formInputData01A19CC49DE474D6A0F3268FCA3F1895,
        Map<String, dynamic>? formMetaDataBd53fb899e51,
        Map<String, dynamic>? formHeaderDataE6038e34d74c,
        Map<String, dynamic>? formInputData01A19C60E1ED76E3BDF43D7F75EC659E,
        Map<String, dynamic>? formHeaderData0daaddf3328e,
        Map<String, dynamic>? formMetaDataAafde57e50a9,
        Map<String, dynamic>? formModel0f09547bd9a5,
        List<AddUserSceneDefaultDropdownState>? defaultDropdownState,
        List<AddUserSceneDefaultDropdownState>? defaultDropdownState01A1A0EE48417BD1AB8717449DF32F6E,
        List<AddUserSceneDefaultDropdownState>? defaultDropdownState01A1A0EED849756AB08B6AE965A201B1,
        List<AddUserSceneDefaultDropdownState>? defaultDropdownState01A1A107D99B780BBBBF61F9EA5A9CE8,
        Map<String, dynamic>? formMetaDataA189d77247a8,
        Map<String, dynamic>? formInputData01A1A1A3A59F703B8D7AAF374599F105,
        Map<String, dynamic>? formHeaderData496cbd01466c,
        Map<String, dynamic>? formModel9f74fc3386c9,
    }) {
    return AddUserSceneState(
        formInputData: formInputData ?? this.formInputData,
        formHeaderData: formHeaderData ?? this.formHeaderData,
        formModel: formModel ?? this.formModel,
        formMetaData: formMetaData ?? this.formMetaData,
        formModel0594adb7127e: formModel0594adb7127e ?? this.formModel0594adb7127e,
        formInputData01A19CC49DE474D6A0F3268FCA3F1895: formInputData01A19CC49DE474D6A0F3268FCA3F1895 ?? this.formInputData01A19CC49DE474D6A0F3268FCA3F1895,
        formMetaDataBd53fb899e51: formMetaDataBd53fb899e51 ?? this.formMetaDataBd53fb899e51,
        formHeaderDataE6038e34d74c: formHeaderDataE6038e34d74c ?? this.formHeaderDataE6038e34d74c,
        formInputData01A19C60E1ED76E3BDF43D7F75EC659E: formInputData01A19C60E1ED76E3BDF43D7F75EC659E ?? this.formInputData01A19C60E1ED76E3BDF43D7F75EC659E,
        formHeaderData0daaddf3328e: formHeaderData0daaddf3328e ?? this.formHeaderData0daaddf3328e,
        formMetaDataAafde57e50a9: formMetaDataAafde57e50a9 ?? this.formMetaDataAafde57e50a9,
        formModel0f09547bd9a5: formModel0f09547bd9a5 ?? this.formModel0f09547bd9a5,
        defaultDropdownState: defaultDropdownState ?? this.defaultDropdownState,
        defaultDropdownState01A1A0EE48417BD1AB8717449DF32F6E: defaultDropdownState01A1A0EE48417BD1AB8717449DF32F6E ?? this.defaultDropdownState01A1A0EE48417BD1AB8717449DF32F6E,
        defaultDropdownState01A1A0EED849756AB08B6AE965A201B1: defaultDropdownState01A1A0EED849756AB08B6AE965A201B1 ?? this.defaultDropdownState01A1A0EED849756AB08B6AE965A201B1,
        defaultDropdownState01A1A107D99B780BBBBF61F9EA5A9CE8: defaultDropdownState01A1A107D99B780BBBBF61F9EA5A9CE8 ?? this.defaultDropdownState01A1A107D99B780BBBBF61F9EA5A9CE8,
        formMetaDataA189d77247a8: formMetaDataA189d77247a8 ?? this.formMetaDataA189d77247a8,
        formInputData01A1A1A3A59F703B8D7AAF374599F105: formInputData01A1A1A3A59F703B8D7AAF374599F105 ?? this.formInputData01A1A1A3A59F703B8D7AAF374599F105,
        formHeaderData496cbd01466c: formHeaderData496cbd01466c ?? this.formHeaderData496cbd01466c,
        formModel9f74fc3386c9: formModel9f74fc3386c9 ?? this.formModel9f74fc3386c9,
    );
    }

@override
List<Object?> get props => [
    formInputData,
    formHeaderData,
    formModel,
    formMetaData,
    formModel0594adb7127e,
    formInputData01A19CC49DE474D6A0F3268FCA3F1895,
    formMetaDataBd53fb899e51,
    formHeaderDataE6038e34d74c,
    formInputData01A19C60E1ED76E3BDF43D7F75EC659E,
    formHeaderData0daaddf3328e,
    formMetaDataAafde57e50a9,
    formModel0f09547bd9a5,
    defaultDropdownState,
    defaultDropdownState01A1A0EE48417BD1AB8717449DF32F6E,
    defaultDropdownState01A1A0EED849756AB08B6AE965A201B1,
    defaultDropdownState01A1A107D99B780BBBBF61F9EA5A9CE8,
    formMetaDataA189d77247a8,
    formInputData01A1A1A3A59F703B8D7AAF374599F105,
    formHeaderData496cbd01466c,
    formModel9f74fc3386c9,
];
}
