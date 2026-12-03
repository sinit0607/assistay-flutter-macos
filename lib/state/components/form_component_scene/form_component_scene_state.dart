part of 'form_component_scene_bloc.dart';



class FormComponentSceneState extends Equatable {
        final Map<String, dynamic> formHeaderData;
        final Map<String, dynamic> formModel;
        final Map<String, dynamic> formMetaData;
        final Map<String, dynamic> formInputData;
        final Map<String, dynamic> formHeaderData4831d5b96b3d;
        final Map<String, dynamic> formMetaDataA26acf5fe914;
        final Map<String, dynamic> formModel31e3f28ba33f;

    const FormComponentSceneState({
        required this.formHeaderData,
        required this.formModel,
        required this.formMetaData,
        required this.formInputData,
        required this.formHeaderData4831d5b96b3d,
        required this.formMetaDataA26acf5fe914,
        required this.formModel31e3f28ba33f,
    });

    factory FormComponentSceneState.initial() => FormComponentSceneState(
        formHeaderData: const <String, dynamic>{},
        formModel: const <String, dynamic>{'model': <String, dynamic>{'fields': <String, dynamic>{}, 'order': <dynamic>[]}, 'state': <String, dynamic>{'isDirty': false, 'isValid': false, 'touched': <String, dynamic>{}, 'errors': <String, dynamic>{}}},
        formMetaData: const <String, dynamic>{'formData': <String, dynamic>{'id': '22e6304b595d4cb5', 'name': 'QForm', 'state': <String, dynamic>{'isSubmitted': false, 'isDirty': false, 'isValid': false, 'touched': <String, dynamic>{}, 'errors': <String, dynamic>{}}}},
        formInputData: const <String, dynamic>{},
        formHeaderData4831d5b96b3d: const <String, dynamic>{},
        formMetaDataA26acf5fe914: const <String, dynamic>{'formData': <String, dynamic>{'id': '22e6304b595d4cb5', 'name': 'QForm', 'state': <String, dynamic>{'isSubmitted': false, 'isDirty': false, 'isValid': false, 'touched': <String, dynamic>{}, 'errors': <String, dynamic>{}}}},
        formModel31e3f28ba33f: const <String, dynamic>{'model': <String, dynamic>{'fields': <String, dynamic>{'50f63a6fe04945f5': <String, dynamic>{'config': <String, dynamic>{'id': 'text', 'type': 'text', 'inputProps': <String, dynamic>{'autocomplete': false, 'spellcheck': false, 'autocorrect': false, 'autoFocus': false, 'readOnly': false, 'disabled': false, 'keyboardType': 'text'}}, 'validation': <String, dynamic>{'autoValidation': false, 'isValid': false, 'errors': <dynamic>[], 'rules': <dynamic>[]}, 'value': <String, dynamic>{'default': '', 'initial': '', 'current': ''}}}, 'order': <dynamic>[]}, 'state': <String, dynamic>{'isDirty': false, 'isValid': false, 'touched': <String, dynamic>{}, 'errors': <String, dynamic>{}}},
    );

    FormComponentSceneState copyWith({
        Map<String, dynamic>? formHeaderData,
        Map<String, dynamic>? formModel,
        Map<String, dynamic>? formMetaData,
        Map<String, dynamic>? formInputData,
        Map<String, dynamic>? formHeaderData4831d5b96b3d,
        Map<String, dynamic>? formMetaDataA26acf5fe914,
        Map<String, dynamic>? formModel31e3f28ba33f,
    }) {
    return FormComponentSceneState(
        formHeaderData: formHeaderData ?? this.formHeaderData,
        formModel: formModel ?? this.formModel,
        formMetaData: formMetaData ?? this.formMetaData,
        formInputData: formInputData ?? this.formInputData,
        formHeaderData4831d5b96b3d: formHeaderData4831d5b96b3d ?? this.formHeaderData4831d5b96b3d,
        formMetaDataA26acf5fe914: formMetaDataA26acf5fe914 ?? this.formMetaDataA26acf5fe914,
        formModel31e3f28ba33f: formModel31e3f28ba33f ?? this.formModel31e3f28ba33f,
    );
    }

@override
List<Object?> get props => [
    formHeaderData,
    formModel,
    formMetaData,
    formInputData,
    formHeaderData4831d5b96b3d,
    formMetaDataA26acf5fe914,
    formModel31e3f28ba33f,
];
}
