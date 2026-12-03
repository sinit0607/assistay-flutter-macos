part of 'staff_login_scene_bloc.dart';



class StaffLoginSceneState extends Equatable {
        final Map<String, dynamic> formInputData;
        final Map<String, dynamic> formMetaData92ea0b2dea5c;
        final Map<String, dynamic> formHeaderData1f8d6633ddf9;
        final Map<String, dynamic> formModel691e4d313a8d;

    const StaffLoginSceneState({
        required this.formInputData,
        required this.formMetaData92ea0b2dea5c,
        required this.formHeaderData1f8d6633ddf9,
        required this.formModel691e4d313a8d,
    });

    factory StaffLoginSceneState.initial() => StaffLoginSceneState(
        formInputData: const <String, dynamic>{'text': 'admin', 'text_copy': ''},
        formMetaData92ea0b2dea5c: const <String, dynamic>{'formData': <String, dynamic>{'id': 'f629dea6e66849ba', 'name': 'QForm', 'state': <String, dynamic>{'isSubmitted': false, 'isDirty': false, 'isValid': false, 'touched': <String, dynamic>{}, 'errors': <String, dynamic>{}}}},
        formHeaderData1f8d6633ddf9: const <String, dynamic>{},
        formModel691e4d313a8d: const <String, dynamic>{'model': <String, dynamic>{'fields': <String, dynamic>{'47a8f3d89f40436e': <String, dynamic>{'config': <String, dynamic>{'id': 'text', 'type': 'text', 'inputProps': <String, dynamic>{'autocomplete': false, 'spellcheck': false, 'autocorrect': false, 'autoFocus': false, 'readOnly': false, 'disabled': false, 'keyboardType': 'text'}}, 'validation': <String, dynamic>{'autoValidation': false, 'isValid': false, 'errors': <dynamic>[], 'rules': <dynamic>[]}, 'value': <String, dynamic>{'default': '', 'initial': '', 'current': ''}}, '58ae90805bc34d4c': <String, dynamic>{'config': <String, dynamic>{'id': 'text_copy', 'type': 'number', 'inputProps': <String, dynamic>{'autocomplete': false, 'spellcheck': false, 'autocorrect': false, 'autoFocus': false, 'readOnly': false, 'disabled': false, 'keyboardType': 'text'}}, 'validation': <String, dynamic>{'autoValidation': false, 'isValid': false, 'errors': <dynamic>[], 'rules': <dynamic>[]}, 'value': <String, dynamic>{'default': '', 'initial': '', 'current': ''}}}, 'order': <dynamic>[]}, 'state': <String, dynamic>{'isDirty': false, 'isValid': false, 'touched': <String, dynamic>{}, 'errors': <String, dynamic>{}}},
    );

    StaffLoginSceneState copyWith({
        Map<String, dynamic>? formInputData,
        Map<String, dynamic>? formMetaData92ea0b2dea5c,
        Map<String, dynamic>? formHeaderData1f8d6633ddf9,
        Map<String, dynamic>? formModel691e4d313a8d,
    }) {
    return StaffLoginSceneState(
        formInputData: formInputData ?? this.formInputData,
        formMetaData92ea0b2dea5c: formMetaData92ea0b2dea5c ?? this.formMetaData92ea0b2dea5c,
        formHeaderData1f8d6633ddf9: formHeaderData1f8d6633ddf9 ?? this.formHeaderData1f8d6633ddf9,
        formModel691e4d313a8d: formModel691e4d313a8d ?? this.formModel691e4d313a8d,
    );
    }

@override
List<Object?> get props => [
    formInputData,
    formMetaData92ea0b2dea5c,
    formHeaderData1f8d6633ddf9,
    formModel691e4d313a8d,
];
}
