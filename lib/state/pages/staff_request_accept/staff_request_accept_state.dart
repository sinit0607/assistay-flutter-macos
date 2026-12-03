part of 'staff_request_accept_bloc.dart';

    enum Scene {
        staffRequestAcceptScene,
    }


class StaffRequestAcceptState extends Equatable {
        final Scene currentScene;
        final String markAsCompletedBtn;
        final String uploadedVideoFile;
        final StaffRequestAcceptFileUploadedStatus fileUploadedStatus;

    const StaffRequestAcceptState({
        required this.currentScene,
        required this.markAsCompletedBtn,
        required this.uploadedVideoFile,
        required this.fileUploadedStatus,
    });

    factory StaffRequestAcceptState.initial() => StaffRequestAcceptState(
        currentScene: Scene.staffRequestAcceptScene,
        markAsCompletedBtn: 'Mark as completed',
        uploadedVideoFile: '',
        fileUploadedStatus: StaffRequestAcceptFileUploadedStatus(),
    );

    StaffRequestAcceptState copyWith({
        Scene? currentScene,
        String? markAsCompletedBtn,
        String? uploadedVideoFile,
        StaffRequestAcceptFileUploadedStatus? fileUploadedStatus,
    }) {
    return StaffRequestAcceptState(
        currentScene: currentScene ?? this.currentScene,
        markAsCompletedBtn: markAsCompletedBtn ?? this.markAsCompletedBtn,
        uploadedVideoFile: uploadedVideoFile ?? this.uploadedVideoFile,
        fileUploadedStatus: fileUploadedStatus ?? this.fileUploadedStatus,
    );
    }

@override
List<Object?> get props => [
    currentScene,
    markAsCompletedBtn,
    uploadedVideoFile,
    fileUploadedStatus,
];
}
