part of 'new_request_bloc.dart';

    enum Scene {
        newRequestScene,
    }


class NewRequestState extends Equatable {
        final Scene currentScene;
        final String details;
        final String submitReqBtn;
        final List<NewRequestQuickOptions> quickOptions;

    const NewRequestState({
        required this.currentScene,
        required this.details,
        required this.submitReqBtn,
        required this.quickOptions,
    });

    factory NewRequestState.initial() => NewRequestState(
        currentScene: Scene.newRequestScene,
        details: '',
        submitReqBtn: 'Submit Request',
        quickOptions: const [NewRequestQuickOptions(name: 'Fresh Towel', is_selected: 'false', Current_Index: NewRequestQuickOptionsCurrentIndex.empty), NewRequestQuickOptions(name: 'Room Cleaning', is_selected: 'false', Current_Index: NewRequestQuickOptionsCurrentIndex.empty), NewRequestQuickOptions(name: 'Toiletries', is_selected: 'false', Current_Index: NewRequestQuickOptionsCurrentIndex.empty), NewRequestQuickOptions(name: 'Bed Linen', is_selected: 'false', Current_Index: NewRequestQuickOptionsCurrentIndex.empty)],
    );

    NewRequestState copyWith({
        Scene? currentScene,
        String? details,
        String? submitReqBtn,
        List<NewRequestQuickOptions>? quickOptions,
    }) {
    return NewRequestState(
        currentScene: currentScene ?? this.currentScene,
        details: details ?? this.details,
        submitReqBtn: submitReqBtn ?? this.submitReqBtn,
        quickOptions: quickOptions ?? this.quickOptions,
    );
    }

@override
List<Object?> get props => [
    currentScene,
    details,
    submitReqBtn,
    quickOptions,
];
}
