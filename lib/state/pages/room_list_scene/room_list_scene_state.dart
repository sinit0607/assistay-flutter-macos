part of 'room_list_scene_bloc.dart';



class RoomListSceneState extends Equatable {
        final Map<String, dynamic> formMetaData;
        final Map<String, dynamic> formInputData;
        final Map<String, dynamic> formModel;
        final Map<String, dynamic> formHeaderData;

    const RoomListSceneState({
        required this.formMetaData,
        required this.formInputData,
        required this.formModel,
        required this.formHeaderData,
    });

    factory RoomListSceneState.initial() => RoomListSceneState(
        formMetaData: const <String, dynamic>{'formData': <String, dynamic>{'id': '405227d70a5f4f7f', 'name': 'QForm', 'state': <String, dynamic>{'isSubmitted': false, 'isDirty': false, 'isValid': false, 'touched': <String, dynamic>{}, 'errors': <String, dynamic>{}}}},
        formInputData: const <String, dynamic>{'search': ''},
        formModel: const <String, dynamic>{'model': <String, dynamic>{'fields': <String, dynamic>{'58027815726043cd': <String, dynamic>{'config': <String, dynamic>{'id': 'search', 'type': 'text', 'inputProps': <String, dynamic>{'autocomplete': false, 'spellcheck': false, 'autocorrect': false, 'autoFocus': false, 'readOnly': false, 'disabled': false, 'keyboardType': 'text'}}, 'validation': <String, dynamic>{'autoValidation': false, 'isValid': false, 'errors': <dynamic>[], 'rules': <dynamic>[]}, 'value': <String, dynamic>{'default': '', 'initial': '', 'current': ''}}}, 'order': <dynamic>[]}, 'state': <String, dynamic>{'isDirty': false, 'isValid': false, 'touched': <String, dynamic>{}, 'errors': <String, dynamic>{}}},
        formHeaderData: const <String, dynamic>{},
    );

    RoomListSceneState copyWith({
        Map<String, dynamic>? formMetaData,
        Map<String, dynamic>? formInputData,
        Map<String, dynamic>? formModel,
        Map<String, dynamic>? formHeaderData,
    }) {
    return RoomListSceneState(
        formMetaData: formMetaData ?? this.formMetaData,
        formInputData: formInputData ?? this.formInputData,
        formModel: formModel ?? this.formModel,
        formHeaderData: formHeaderData ?? this.formHeaderData,
    );
    }

@override
List<Object?> get props => [
    formMetaData,
    formInputData,
    formModel,
    formHeaderData,
];
}
