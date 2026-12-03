part of 'notifications_scene_bloc.dart';



class NotificationsSceneState extends Equatable {
        final Map<String, dynamic> formInputData;
        final Map<String, dynamic> formHeaderData;
        final Map<String, dynamic> formMetaData;
        final Map<String, dynamic> formModel;

    const NotificationsSceneState({
        required this.formInputData,
        required this.formHeaderData,
        required this.formMetaData,
        required this.formModel,
    });

    factory NotificationsSceneState.initial() => NotificationsSceneState(
        formInputData: const <String, dynamic>{},
        formHeaderData: const <String, dynamic>{},
        formMetaData: const <String, dynamic>{'formData': <String, dynamic>{'id': '37ada61ce56f475e', 'name': 'QForm', 'state': <String, dynamic>{'isSubmitted': false, 'isDirty': false, 'isValid': false, 'touched': <String, dynamic>{}, 'errors': <String, dynamic>{}}}},
        formModel: const <String, dynamic>{'model': <String, dynamic>{'fields': <String, dynamic>{}, 'order': <dynamic>[]}, 'state': <String, dynamic>{'isDirty': false, 'isValid': false, 'touched': <String, dynamic>{}, 'errors': <String, dynamic>{}}},
    );

    NotificationsSceneState copyWith({
        Map<String, dynamic>? formInputData,
        Map<String, dynamic>? formHeaderData,
        Map<String, dynamic>? formMetaData,
        Map<String, dynamic>? formModel,
    }) {
    return NotificationsSceneState(
        formInputData: formInputData ?? this.formInputData,
        formHeaderData: formHeaderData ?? this.formHeaderData,
        formMetaData: formMetaData ?? this.formMetaData,
        formModel: formModel ?? this.formModel,
    );
    }

@override
List<Object?> get props => [
    formInputData,
    formHeaderData,
    formMetaData,
    formModel,
];
}
