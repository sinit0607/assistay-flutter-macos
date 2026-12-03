part of 'user_list_scene_bloc.dart';



class UserListSceneState extends Equatable {
        final Map<String, dynamic> formModelFbe544f56926;
        final Map<String, dynamic> formHeaderDataF8a29905eaf7;
        final Map<String, dynamic> formMetaData3594f4050da9;
        final Map<String, dynamic> formInputData;
        final Map<String, dynamic> formInputData01A19B82B33879088081ABEE99C67252;
        final Map<String, dynamic> formModel4fa8c461bfe2;
        final Map<String, dynamic> formMetaData9c0227a10dd0;
        final Map<String, dynamic> formHeaderData5e33241498d1;

    const UserListSceneState({
        required this.formModelFbe544f56926,
        required this.formHeaderDataF8a29905eaf7,
        required this.formMetaData3594f4050da9,
        required this.formInputData,
        required this.formInputData01A19B82B33879088081ABEE99C67252,
        required this.formModel4fa8c461bfe2,
        required this.formMetaData9c0227a10dd0,
        required this.formHeaderData5e33241498d1,
    });

    factory UserListSceneState.initial() => UserListSceneState(
        formModelFbe544f56926: const <String, dynamic>{'model': <String, dynamic>{'fields': <String, dynamic>{}, 'order': <dynamic>[]}, 'state': <String, dynamic>{'isDirty': false, 'isValid': false, 'touched': <String, dynamic>{}, 'errors': <String, dynamic>{}}},
        formHeaderDataF8a29905eaf7: const <String, dynamic>{},
        formMetaData3594f4050da9: const <String, dynamic>{'formData': <String, dynamic>{'id': 'bab9b85a81ff465f', 'name': 'QForm', 'state': <String, dynamic>{'isSubmitted': false, 'isDirty': false, 'isValid': false, 'touched': <String, dynamic>{}, 'errors': <String, dynamic>{}}}},
        formInputData: const <String, dynamic>{'search_list': ''},
        formInputData01A19B82B33879088081ABEE99C67252: const <String, dynamic>{'search': ''},
        formModel4fa8c461bfe2: const <String, dynamic>{'model': <String, dynamic>{'fields': <String, dynamic>{'3b39f8e0f16044ab': <String, dynamic>{'config': <String, dynamic>{'id': 'search', 'type': 'text', 'inputProps': <String, dynamic>{'autocomplete': false, 'spellcheck': false, 'autocorrect': false, 'autoFocus': false, 'readOnly': false, 'disabled': false, 'keyboardType': 'text'}}, 'validation': <String, dynamic>{'autoValidation': false, 'isValid': false, 'errors': <dynamic>[], 'rules': <dynamic>[]}, 'value': <String, dynamic>{'default': '', 'initial': '', 'current': ''}}}, 'order': <dynamic>[]}, 'state': <String, dynamic>{'isDirty': false, 'isValid': false, 'touched': <String, dynamic>{}, 'errors': <String, dynamic>{}}},
        formMetaData9c0227a10dd0: const <String, dynamic>{'formData': <String, dynamic>{'id': 'c1d9decc8e3d4f00', 'name': 'QForm', 'state': <String, dynamic>{'isSubmitted': false, 'isDirty': false, 'isValid': false, 'touched': <String, dynamic>{}, 'errors': <String, dynamic>{}}}},
        formHeaderData5e33241498d1: const <String, dynamic>{},
    );

    UserListSceneState copyWith({
        Map<String, dynamic>? formModelFbe544f56926,
        Map<String, dynamic>? formHeaderDataF8a29905eaf7,
        Map<String, dynamic>? formMetaData3594f4050da9,
        Map<String, dynamic>? formInputData,
        Map<String, dynamic>? formInputData01A19B82B33879088081ABEE99C67252,
        Map<String, dynamic>? formModel4fa8c461bfe2,
        Map<String, dynamic>? formMetaData9c0227a10dd0,
        Map<String, dynamic>? formHeaderData5e33241498d1,
    }) {
    return UserListSceneState(
        formModelFbe544f56926: formModelFbe544f56926 ?? this.formModelFbe544f56926,
        formHeaderDataF8a29905eaf7: formHeaderDataF8a29905eaf7 ?? this.formHeaderDataF8a29905eaf7,
        formMetaData3594f4050da9: formMetaData3594f4050da9 ?? this.formMetaData3594f4050da9,
        formInputData: formInputData ?? this.formInputData,
        formInputData01A19B82B33879088081ABEE99C67252: formInputData01A19B82B33879088081ABEE99C67252 ?? this.formInputData01A19B82B33879088081ABEE99C67252,
        formModel4fa8c461bfe2: formModel4fa8c461bfe2 ?? this.formModel4fa8c461bfe2,
        formMetaData9c0227a10dd0: formMetaData9c0227a10dd0 ?? this.formMetaData9c0227a10dd0,
        formHeaderData5e33241498d1: formHeaderData5e33241498d1 ?? this.formHeaderData5e33241498d1,
    );
    }

@override
List<Object?> get props => [
    formModelFbe544f56926,
    formHeaderDataF8a29905eaf7,
    formMetaData3594f4050da9,
    formInputData,
    formInputData01A19B82B33879088081ABEE99C67252,
    formModel4fa8c461bfe2,
    formMetaData9c0227a10dd0,
    formHeaderData5e33241498d1,
];
}
