part of 'app_bloc.dart';


abstract class AppEvent extends Equatable {
const AppEvent();

@override
List<Object?> get props => [];
  }


    class AppEmptyValueEvent extends AppEvent {
    final String? value;

    const AppEmptyValueEvent(this.value);

    @override
    List<Object?> get props => [value];
      }
    class AppBaseUrlEvent extends AppEvent {
    final String? value;

    const AppBaseUrlEvent(this.value);

    @override
    List<Object?> get props => [value];
      }
    class AppSelectedServiceEvent extends AppEvent {
    final String? value;

    const AppSelectedServiceEvent(this.value);

    @override
    List<Object?> get props => [value];
      }
    class AppRoomListEvent extends AppEvent {
    final List<AppRoomList>? value;

    const AppRoomListEvent(this.value);

    @override
    List<Object?> get props => [value];
      }
    class AppTokenEvent extends AppEvent {
    final String? value;

    const AppTokenEvent(this.value);

    @override
    List<Object?> get props => [value];
      }
    class AppSelectedRoomEvent extends AppEvent {
    final AppSelectedRoom? value;

    const AppSelectedRoomEvent(this.value);

    @override
    List<Object?> get props => [value];
      }
    class AppLoginDataEvent extends AppEvent {
    final AppLoginData? value;

    const AppLoginDataEvent(this.value);

    @override
    List<Object?> get props => [value];
      }
    class AppMyRequestListEvent extends AppEvent {
    final List<AppMyRequestList>? value;

    const AppMyRequestListEvent(this.value);

    @override
    List<Object?> get props => [value];
      }
    class AppCategoryListEvent extends AppEvent {
    final List<AppCategoryList>? value;

    const AppCategoryListEvent(this.value);

    @override
    List<Object?> get props => [value];
      }
    class AppSelectedCategoryEvent extends AppEvent {
    final AppSelectedCategory? value;

    const AppSelectedCategoryEvent(this.value);

    @override
    List<Object?> get props => [value];
      }
    class AppCreatedRequestDataEvent extends AppEvent {
    final AppCreatedRequestData? value;

    const AppCreatedRequestDataEvent(this.value);

    @override
    List<Object?> get props => [value];
      }
    class AppToastEvent extends AppEvent {
    final AppToast? value;

    const AppToastEvent(this.value);

    @override
    List<Object?> get props => [value];
      }
    class AppStaffListDataEvent extends AppEvent {
    final List<AppStaffListData>? value;

    const AppStaffListDataEvent(this.value);

    @override
    List<Object?> get props => [value];
      }
    class AppNavbarActiveBtnEvent extends AppEvent {
    final String? value;

    const AppNavbarActiveBtnEvent(this.value);

    @override
    List<Object?> get props => [value];
      }
    class AppReqDetailsClickedIdEvent extends AppEvent {
    final String? value;

    const AppReqDetailsClickedIdEvent(this.value);

    @override
    List<Object?> get props => [value];
      }
    class AppReqDetailsDataEvent extends AppEvent {
    final AppReqDetailsData? value;

    const AppReqDetailsDataEvent(this.value);

    @override
    List<Object?> get props => [value];
      }
    class AppLogoutBtnEvent extends AppEvent {
    final String? value;

    const AppLogoutBtnEvent(this.value);

    @override
    List<Object?> get props => [value];
      }
    class AppEmptyObjectEvent extends AppEvent {
    final AppEmptyObject? value;

    const AppEmptyObjectEvent(this.value);

    @override
    List<Object?> get props => [value];
      }
    class AppStaffHomeReqListEvent extends AppEvent {
    final List<AppStaffHomeReqList>? value;

    const AppStaffHomeReqListEvent(this.value);

    @override
    List<Object?> get props => [value];
      }
    class AppSelectedReqDataEvent extends AppEvent {
    final String? value;

    const AppSelectedReqDataEvent(this.value);

    @override
    List<Object?> get props => [value];
      }
    class AppSelectedReqDataObjectEvent extends AppEvent {
    final AppSelectedReqDataObject? value;

    const AppSelectedReqDataObjectEvent(this.value);

    @override
    List<Object?> get props => [value];
      }
    class AppUserListEvent extends AppEvent {
    final List<AppUserList>? value;

    const AppUserListEvent(this.value);

    @override
    List<Object?> get props => [value];
      }
    class AppStaffAcceptedReqListEvent extends AppEvent {
    final List<AppStaffAcceptedReqList>? value;

    const AppStaffAcceptedReqListEvent(this.value);

    @override
    List<Object?> get props => [value];
      }
    class AppStaffCompletedListEvent extends AppEvent {
    final List<AppStaffCompletedList>? value;

    const AppStaffCompletedListEvent(this.value);

    @override
    List<Object?> get props => [value];
      }
    class AppCancelRequestEvent extends AppEvent {
    final String? value;

    const AppCancelRequestEvent(this.value);

    @override
    List<Object?> get props => [value];
      }
    class AppCancelBtnEvent extends AppEvent {
    final String? value;

    const AppCancelBtnEvent(this.value);

    @override
    List<Object?> get props => [value];
      }
    class AppSelectedRoomForEditEvent extends AppEvent {
    final AppSelectedRoomForEdit? value;

    const AppSelectedRoomForEditEvent(this.value);

    @override
    List<Object?> get props => [value];
      }
    class AppSelectedServiceForEditEvent extends AppEvent {
    final AppSelectedServiceForEdit? value;

    const AppSelectedServiceForEditEvent(this.value);

    @override
    List<Object?> get props => [value];
      }
    class AppSelectedUserForEditEvent extends AppEvent {
    final AppSelectedUserForEdit? value;

    const AppSelectedUserForEditEvent(this.value);

    @override
    List<Object?> get props => [value];
      }
    class AppSaveBtnPropsEvent extends AppEvent {
    final String? value;

    const AppSaveBtnPropsEvent(this.value);

    @override
    List<Object?> get props => [value];
      }
    class AppImageBucketFileEvent extends AppEvent {
    final String? value;

    const AppImageBucketFileEvent(this.value);

    @override
    List<Object?> get props => [value];
      }
    class AppFileUploadResEvent extends AppEvent {
    final AppFileUploadRes? value;

    const AppFileUploadResEvent(this.value);

    @override
    List<Object?> get props => [value];
      }
    class AppUsersReqDetailsDataEvent extends AppEvent {
    final AppUsersReqDetailsData? value;

    const AppUsersReqDetailsDataEvent(this.value);

    @override
    List<Object?> get props => [value];
      }
    class AppNoticationDataEvent extends AppEvent {
    final List<AppNoticationData>? value;

    const AppNoticationDataEvent(this.value);

    @override
    List<Object?> get props => [value];
      }
    class AppDeviceTokenEvent extends AppEvent {
    final String? value;

    const AppDeviceTokenEvent(this.value);

    @override
    List<Object?> get props => [value];
      }
    class AppDeviceTypeEvent extends AppEvent {
    final String? value;

    const AppDeviceTypeEvent(this.value);

    @override
    List<Object?> get props => [value];
      }
    class AppEmptyStringEvent extends AppEvent {
    final String? value;

    const AppEmptyStringEvent(this.value);

    @override
    List<Object?> get props => [value];
      }
    class AppSummaryEvent extends AppEvent {
    final AppSummary? value;

    const AppSummaryEvent(this.value);

    @override
    List<Object?> get props => [value];
      }
    class AppAllRequestDataEvent extends AppEvent {
    final List<AppAllRequestData>? value;

    const AppAllRequestDataEvent(this.value);

    @override
    List<Object?> get props => [value];
      }
    class AppReqCountSammaryEvent extends AppEvent {
    final AppReqCountSammary? value;

    const AppReqCountSammaryEvent(this.value);

    @override
    List<Object?> get props => [value];
      }
    class AppReqDetailsAttachmentsEvent extends AppEvent {
    final List<AppReqDetailsAttachments>? value;

    const AppReqDetailsAttachmentsEvent(this.value);

    @override
    List<Object?> get props => [value];
      }
    class AppReqDetailsAttachmentsMetadatasEvent extends AppEvent {
    final List<AppReqDetailsAttachmentsMetadatas>? value;

    const AppReqDetailsAttachmentsMetadatasEvent(this.value);

    @override
    List<Object?> get props => [value];
      }
    class AppFileUploadResDataEvent extends AppEvent {
    final List<AppFileUploadResData>? value;

    const AppFileUploadResDataEvent(this.value);

    @override
    List<Object?> get props => [value];
      }
    class AppAttachedmentDataObjectEvent extends AppEvent {
    final AppAttachedmentDataObject? value;

    const AppAttachedmentDataObjectEvent(this.value);

    @override
    List<Object?> get props => [value];
      }
    class AppReqSentPageReqDetailsEvent extends AppEvent {
    final AppReqSentPageReqDetails? value;

    const AppReqSentPageReqDetailsEvent(this.value);

    @override
    List<Object?> get props => [value];
      }
    class AppNewReqIdEvent extends AppEvent {
    final String? value;

    const AppNewReqIdEvent(this.value);

    @override
    List<Object?> get props => [value];
      }
    class AppAudioIdEvent extends AppEvent {
    final String? value;

    const AppAudioIdEvent(this.value);

    @override
    List<Object?> get props => [value];
      }
    class AppPlayPauseStatusEvent extends AppEvent {
    final String? value;

    const AppPlayPauseStatusEvent(this.value);

    @override
    List<Object?> get props => [value];
      }
    class AppSelectedStaffForEditEvent extends AppEvent {
    final AppSelectedStaffForEdit? value;

    const AppSelectedStaffForEditEvent(this.value);

    @override
    List<Object?> get props => [value];
      }
    class AppUpdateBtnPropsEvent extends AppEvent {
    final String? value;

    const AppUpdateBtnPropsEvent(this.value);

    @override
    List<Object?> get props => [value];
      }

