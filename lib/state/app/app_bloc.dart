import 'dart:async';
import 'package:flutter/material.dart' hide Icons;
import 'package:equatable/equatable.dart';
import 'package:kuick_studio_export_flutter/state/app/models/app_room_list.dart';
import 'package:kuick_studio_export_flutter/state/app/models/app_selected_room.dart';
import 'package:kuick_studio_export_flutter/state/app/models/app_login_data.dart';
import 'package:kuick_studio_export_flutter/state/app/models/app_my_request_list.dart';
import 'package:kuick_studio_export_flutter/state/app/models/app_category_list.dart';
import 'package:kuick_studio_export_flutter/state/app/models/app_selected_category.dart';
import 'package:kuick_studio_export_flutter/state/app/models/app_created_request_data.dart';
import 'package:kuick_studio_export_flutter/state/app/models/app_toast.dart';
import 'package:kuick_studio_export_flutter/state/app/models/app_staff_list_data.dart';
import 'package:kuick_studio_export_flutter/state/app/models/app_req_details_data.dart';
import 'package:kuick_studio_export_flutter/state/app/models/app_empty_object.dart';
import 'package:kuick_studio_export_flutter/state/app/models/app_staff_home_req_list.dart';
import 'package:kuick_studio_export_flutter/state/app/models/app_selected_req_data_object.dart';
import 'package:kuick_studio_export_flutter/state/app/models/app_user_list.dart';
import 'package:kuick_studio_export_flutter/state/app/models/app_staff_accepted_req_list.dart';
import 'package:kuick_studio_export_flutter/state/app/models/app_staff_completed_list.dart';
import 'package:kuick_studio_export_flutter/state/app/models/app_selected_room_for_edit.dart';
import 'package:kuick_studio_export_flutter/state/app/models/app_selected_service_for_edit.dart';
import 'package:kuick_studio_export_flutter/state/app/models/app_selected_user_for_edit.dart';
import 'package:kuick_studio_export_flutter/state/app/models/app_file_upload_res.dart';
import 'package:kuick_studio_export_flutter/state/app/models/app_users_req_details_data.dart';
import 'package:kuick_studio_export_flutter/state/app/models/app_notication_data.dart';
import 'package:kuick_studio_export_flutter/state/app/models/app_summary.dart';
import 'package:kuick_studio_export_flutter/state/app/models/app_all_request_data.dart';
import 'package:kuick_studio_export_flutter/state/app/models/app_req_count_sammary.dart';
import 'package:kuick_studio_export_flutter/state/app/models/app_req_details_attachments.dart';
import 'package:kuick_studio_export_flutter/state/app/models/app_req_details_attachments_metadatas.dart';
import 'package:kuick_studio_export_flutter/state/app/models/app_file_upload_res_data.dart';
import 'package:kuick_studio_export_flutter/state/app/models/app_attachedment_data_object.dart';
import 'package:kuick_studio_export_flutter/state/app/models/app_req_sent_page_req_details.dart';
import 'package:kuick_studio_export_flutter/state/app/models/app_selected_staff_for_edit.dart';
export 'package:kuick_studio_export_flutter/state/app/models/app_room_list.dart';
export 'package:kuick_studio_export_flutter/state/app/models/app_selected_room.dart';
export 'package:kuick_studio_export_flutter/state/app/models/app_login_data.dart';
export 'package:kuick_studio_export_flutter/state/app/models/app_my_request_list.dart';
export 'package:kuick_studio_export_flutter/state/app/models/app_category_list.dart';
export 'package:kuick_studio_export_flutter/state/app/models/app_selected_category.dart';
export 'package:kuick_studio_export_flutter/state/app/models/app_created_request_data.dart';
export 'package:kuick_studio_export_flutter/state/app/models/app_toast.dart';
export 'package:kuick_studio_export_flutter/state/app/models/app_staff_list_data.dart';
export 'package:kuick_studio_export_flutter/state/app/models/app_req_details_data.dart';
export 'package:kuick_studio_export_flutter/state/app/models/app_empty_object.dart';
export 'package:kuick_studio_export_flutter/state/app/models/app_staff_home_req_list.dart';
export 'package:kuick_studio_export_flutter/state/app/models/app_selected_req_data_object.dart';
export 'package:kuick_studio_export_flutter/state/app/models/app_user_list.dart';
export 'package:kuick_studio_export_flutter/state/app/models/app_staff_accepted_req_list.dart';
export 'package:kuick_studio_export_flutter/state/app/models/app_staff_completed_list.dart';
export 'package:kuick_studio_export_flutter/state/app/models/app_selected_room_for_edit.dart';
export 'package:kuick_studio_export_flutter/state/app/models/app_selected_service_for_edit.dart';
export 'package:kuick_studio_export_flutter/state/app/models/app_selected_user_for_edit.dart';
export 'package:kuick_studio_export_flutter/state/app/models/app_file_upload_res.dart';
export 'package:kuick_studio_export_flutter/state/app/models/app_users_req_details_data.dart';
export 'package:kuick_studio_export_flutter/state/app/models/app_notication_data.dart';
export 'package:kuick_studio_export_flutter/state/app/models/app_summary.dart';
export 'package:kuick_studio_export_flutter/state/app/models/app_all_request_data.dart';
export 'package:kuick_studio_export_flutter/state/app/models/app_req_count_sammary.dart';
export 'package:kuick_studio_export_flutter/state/app/models/app_req_details_attachments.dart';
export 'package:kuick_studio_export_flutter/state/app/models/app_req_details_attachments_metadatas.dart';
export 'package:kuick_studio_export_flutter/state/app/models/app_file_upload_res_data.dart';
export 'package:kuick_studio_export_flutter/state/app/models/app_attachedment_data_object.dart';
export 'package:kuick_studio_export_flutter/state/app/models/app_req_sent_page_req_details.dart';
export 'package:kuick_studio_export_flutter/state/app/models/app_selected_staff_for_edit.dart';
import 'package:hydrated_bloc/hydrated_bloc.dart';
import 'package:kuick_studio_export_flutter/core/closed_bloc_guard.dart';




part 'app_event.dart';
part 'app_state.dart';

class AppBloc extends HydratedBloc<AppEvent,
  AppState>
  with ClosedBlocGuard<AppEvent, AppState> {

      AppBloc() : super(AppState.initial()) {
      
          on<AppEmptyValueEvent>(_onEmptyValue);
          on<AppBaseUrlEvent>(_onBaseUrl);
          on<AppSelectedServiceEvent>(_onSelectedService);
          on<AppRoomListEvent>(_onRoomList);
          on<AppTokenEvent>(_onToken);
          on<AppSelectedRoomEvent>(_onSelectedRoom);
          on<AppLoginDataEvent>(_onLoginData);
          on<AppMyRequestListEvent>(_onMyRequestList);
          on<AppCategoryListEvent>(_onCategoryList);
          on<AppSelectedCategoryEvent>(_onSelectedCategory);
          on<AppCreatedRequestDataEvent>(_onCreatedRequestData);
          on<AppToastEvent>(_onToast);
          on<AppStaffListDataEvent>(_onStaffListData);
          on<AppNavbarActiveBtnEvent>(_onNavbarActiveBtn);
          on<AppReqDetailsClickedIdEvent>(_onReqDetailsClickedId);
          on<AppReqDetailsDataEvent>(_onReqDetailsData);
          on<AppLogoutBtnEvent>(_onLogoutBtn);
          on<AppEmptyObjectEvent>(_onEmptyObject);
          on<AppStaffHomeReqListEvent>(_onStaffHomeReqList);
          on<AppSelectedReqDataEvent>(_onSelectedReqData);
          on<AppSelectedReqDataObjectEvent>(_onSelectedReqDataObject);
          on<AppUserListEvent>(_onUserList);
          on<AppStaffAcceptedReqListEvent>(_onStaffAcceptedReqList);
          on<AppStaffCompletedListEvent>(_onStaffCompletedList);
          on<AppCancelRequestEvent>(_onCancelRequest);
          on<AppCancelBtnEvent>(_onCancelBtn);
          on<AppSelectedRoomForEditEvent>(_onSelectedRoomForEdit);
          on<AppSelectedServiceForEditEvent>(_onSelectedServiceForEdit);
          on<AppSelectedUserForEditEvent>(_onSelectedUserForEdit);
          on<AppSaveBtnPropsEvent>(_onSaveBtnProps);
          on<AppImageBucketFileEvent>(_onImageBucketFile);
          on<AppFileUploadResEvent>(_onFileUploadRes);
          on<AppUsersReqDetailsDataEvent>(_onUsersReqDetailsData);
          on<AppNoticationDataEvent>(_onNoticationData);
          on<AppDeviceTokenEvent>(_onDeviceToken);
          on<AppDeviceTypeEvent>(_onDeviceType);
          on<AppEmptyStringEvent>(_onEmptyString);
          on<AppSummaryEvent>(_onSummary);
          on<AppAllRequestDataEvent>(_onAllRequestData);
          on<AppReqCountSammaryEvent>(_onReqCountSammary);
          on<AppReqDetailsAttachmentsEvent>(_onReqDetailsAttachments);
          on<AppReqDetailsAttachmentsMetadatasEvent>(_onReqDetailsAttachmentsMetadatas);
          on<AppFileUploadResDataEvent>(_onFileUploadResData);
          on<AppAttachedmentDataObjectEvent>(_onAttachedmentDataObject);
          on<AppReqSentPageReqDetailsEvent>(_onReqSentPageReqDetails);
          on<AppNewReqIdEvent>(_onNewReqId);
          on<AppAudioIdEvent>(_onAudioId);
          on<AppPlayPauseStatusEvent>(_onPlayPauseStatus);
          on<AppSelectedStaffForEditEvent>(_onSelectedStaffForEdit);
          on<AppUpdateBtnPropsEvent>(_onUpdateBtnProps);
                }



                      FutureOr<void> _onEmptyValue(
                        AppEmptyValueEvent event,
                        Emitter<AppState> emit,
                          ) {
                          emit(state.copyWith(emptyValue: event.value));
                          }
                      FutureOr<void> _onBaseUrl(
                        AppBaseUrlEvent event,
                        Emitter<AppState> emit,
                          ) {
                          emit(state.copyWith(baseUrl: event.value));
                          }
                      FutureOr<void> _onSelectedService(
                        AppSelectedServiceEvent event,
                        Emitter<AppState> emit,
                          ) {
                          emit(state.copyWith(selectedService: event.value));
                          }
                      FutureOr<void> _onRoomList(
                        AppRoomListEvent event,
                        Emitter<AppState> emit,
                          ) {
                          emit(state.copyWith(roomList: event.value));
                          }
                      FutureOr<void> _onToken(
                        AppTokenEvent event,
                        Emitter<AppState> emit,
                          ) {
                          emit(state.copyWith(token: event.value));
                          }
                      FutureOr<void> _onSelectedRoom(
                        AppSelectedRoomEvent event,
                        Emitter<AppState> emit,
                          ) {
                          emit(state.copyWith(selectedRoom: event.value));
                          }
                      FutureOr<void> _onLoginData(
                        AppLoginDataEvent event,
                        Emitter<AppState> emit,
                          ) {
                          emit(state.copyWith(loginData: event.value));
                          }
                      FutureOr<void> _onMyRequestList(
                        AppMyRequestListEvent event,
                        Emitter<AppState> emit,
                          ) {
                          emit(state.copyWith(myRequestList: event.value));
                          }
                      FutureOr<void> _onCategoryList(
                        AppCategoryListEvent event,
                        Emitter<AppState> emit,
                          ) {
                          emit(state.copyWith(categoryList: event.value));
                          }
                      FutureOr<void> _onSelectedCategory(
                        AppSelectedCategoryEvent event,
                        Emitter<AppState> emit,
                          ) {
                          emit(state.copyWith(selectedCategory: event.value));
                          }
                      FutureOr<void> _onCreatedRequestData(
                        AppCreatedRequestDataEvent event,
                        Emitter<AppState> emit,
                          ) {
                          emit(state.copyWith(createdRequestData: event.value));
                          }
                      FutureOr<void> _onToast(
                        AppToastEvent event,
                        Emitter<AppState> emit,
                          ) {
                          emit(state.copyWith(toast: event.value));
                          }
                      FutureOr<void> _onStaffListData(
                        AppStaffListDataEvent event,
                        Emitter<AppState> emit,
                          ) {
                          emit(state.copyWith(staffListData: event.value));
                          }
                      FutureOr<void> _onNavbarActiveBtn(
                        AppNavbarActiveBtnEvent event,
                        Emitter<AppState> emit,
                          ) {
                          emit(state.copyWith(navbarActiveBtn: event.value));
                          }
                      FutureOr<void> _onReqDetailsClickedId(
                        AppReqDetailsClickedIdEvent event,
                        Emitter<AppState> emit,
                          ) {
                          emit(state.copyWith(reqDetailsClickedId: event.value));
                          }
                      FutureOr<void> _onReqDetailsData(
                        AppReqDetailsDataEvent event,
                        Emitter<AppState> emit,
                          ) {
                          emit(state.copyWith(reqDetailsData: event.value));
                          }
                      FutureOr<void> _onLogoutBtn(
                        AppLogoutBtnEvent event,
                        Emitter<AppState> emit,
                          ) {
                          emit(state.copyWith(logoutBtn: event.value));
                          }
                      FutureOr<void> _onEmptyObject(
                        AppEmptyObjectEvent event,
                        Emitter<AppState> emit,
                          ) {
                          emit(state.copyWith(emptyObject: event.value));
                          }
                      FutureOr<void> _onStaffHomeReqList(
                        AppStaffHomeReqListEvent event,
                        Emitter<AppState> emit,
                          ) {
                          emit(state.copyWith(staffHomeReqList: event.value));
                          }
                      FutureOr<void> _onSelectedReqData(
                        AppSelectedReqDataEvent event,
                        Emitter<AppState> emit,
                          ) {
                          emit(state.copyWith(selectedReqData: event.value));
                          }
                      FutureOr<void> _onSelectedReqDataObject(
                        AppSelectedReqDataObjectEvent event,
                        Emitter<AppState> emit,
                          ) {
                          emit(state.copyWith(selectedReqDataObject: event.value));
                          }
                      FutureOr<void> _onUserList(
                        AppUserListEvent event,
                        Emitter<AppState> emit,
                          ) {
                          emit(state.copyWith(userList: event.value));
                          }
                      FutureOr<void> _onStaffAcceptedReqList(
                        AppStaffAcceptedReqListEvent event,
                        Emitter<AppState> emit,
                          ) {
                          emit(state.copyWith(staffAcceptedReqList: event.value));
                          }
                      FutureOr<void> _onStaffCompletedList(
                        AppStaffCompletedListEvent event,
                        Emitter<AppState> emit,
                          ) {
                          emit(state.copyWith(staffCompletedList: event.value));
                          }
                      FutureOr<void> _onCancelRequest(
                        AppCancelRequestEvent event,
                        Emitter<AppState> emit,
                          ) {
                          emit(state.copyWith(cancelRequest: event.value));
                          }
                      FutureOr<void> _onCancelBtn(
                        AppCancelBtnEvent event,
                        Emitter<AppState> emit,
                          ) {
                          emit(state.copyWith(cancelBtn: event.value));
                          }
                      FutureOr<void> _onSelectedRoomForEdit(
                        AppSelectedRoomForEditEvent event,
                        Emitter<AppState> emit,
                          ) {
                          emit(state.copyWith(selectedRoomForEdit: event.value));
                          }
                      FutureOr<void> _onSelectedServiceForEdit(
                        AppSelectedServiceForEditEvent event,
                        Emitter<AppState> emit,
                          ) {
                          emit(state.copyWith(selectedServiceForEdit: event.value));
                          }
                      FutureOr<void> _onSelectedUserForEdit(
                        AppSelectedUserForEditEvent event,
                        Emitter<AppState> emit,
                          ) {
                          emit(state.copyWith(selectedUserForEdit: event.value));
                          }
                      FutureOr<void> _onSaveBtnProps(
                        AppSaveBtnPropsEvent event,
                        Emitter<AppState> emit,
                          ) {
                          emit(state.copyWith(saveBtnProps: event.value));
                          }
                      FutureOr<void> _onImageBucketFile(
                        AppImageBucketFileEvent event,
                        Emitter<AppState> emit,
                          ) {
                          emit(state.copyWith(imageBucketFile: event.value));
                          }
                      FutureOr<void> _onFileUploadRes(
                        AppFileUploadResEvent event,
                        Emitter<AppState> emit,
                          ) {
                          emit(state.copyWith(fileUploadRes: event.value));
                          }
                      FutureOr<void> _onUsersReqDetailsData(
                        AppUsersReqDetailsDataEvent event,
                        Emitter<AppState> emit,
                          ) {
                          emit(state.copyWith(usersReqDetailsData: event.value));
                          }
                      FutureOr<void> _onNoticationData(
                        AppNoticationDataEvent event,
                        Emitter<AppState> emit,
                          ) {
                          emit(state.copyWith(noticationData: event.value));
                          }
                      FutureOr<void> _onDeviceToken(
                        AppDeviceTokenEvent event,
                        Emitter<AppState> emit,
                          ) {
                          emit(state.copyWith(deviceToken: event.value));
                          }
                      FutureOr<void> _onDeviceType(
                        AppDeviceTypeEvent event,
                        Emitter<AppState> emit,
                          ) {
                          emit(state.copyWith(deviceType: event.value));
                          }
                      FutureOr<void> _onEmptyString(
                        AppEmptyStringEvent event,
                        Emitter<AppState> emit,
                          ) {
                          emit(state.copyWith(emptyString: event.value));
                          }
                      FutureOr<void> _onSummary(
                        AppSummaryEvent event,
                        Emitter<AppState> emit,
                          ) {
                          emit(state.copyWith(summary: event.value));
                          }
                      FutureOr<void> _onAllRequestData(
                        AppAllRequestDataEvent event,
                        Emitter<AppState> emit,
                          ) {
                          emit(state.copyWith(allRequestData: event.value));
                          }
                      FutureOr<void> _onReqCountSammary(
                        AppReqCountSammaryEvent event,
                        Emitter<AppState> emit,
                          ) {
                          emit(state.copyWith(reqCountSammary: event.value));
                          }
                      FutureOr<void> _onReqDetailsAttachments(
                        AppReqDetailsAttachmentsEvent event,
                        Emitter<AppState> emit,
                          ) {
                          emit(state.copyWith(reqDetailsAttachments: event.value));
                          }
                      FutureOr<void> _onReqDetailsAttachmentsMetadatas(
                        AppReqDetailsAttachmentsMetadatasEvent event,
                        Emitter<AppState> emit,
                          ) {
                          emit(state.copyWith(reqDetailsAttachmentsMetadatas: event.value));
                          }
                      FutureOr<void> _onFileUploadResData(
                        AppFileUploadResDataEvent event,
                        Emitter<AppState> emit,
                          ) {
                          emit(state.copyWith(fileUploadResData: event.value));
                          }
                      FutureOr<void> _onAttachedmentDataObject(
                        AppAttachedmentDataObjectEvent event,
                        Emitter<AppState> emit,
                          ) {
                          emit(state.copyWith(attachedmentDataObject: event.value));
                          }
                      FutureOr<void> _onReqSentPageReqDetails(
                        AppReqSentPageReqDetailsEvent event,
                        Emitter<AppState> emit,
                          ) {
                          emit(state.copyWith(reqSentPageReqDetails: event.value));
                          }
                      FutureOr<void> _onNewReqId(
                        AppNewReqIdEvent event,
                        Emitter<AppState> emit,
                          ) {
                          emit(state.copyWith(newReqId: event.value));
                          }
                      FutureOr<void> _onAudioId(
                        AppAudioIdEvent event,
                        Emitter<AppState> emit,
                          ) {
                          emit(state.copyWith(audioId: event.value));
                          }
                      FutureOr<void> _onPlayPauseStatus(
                        AppPlayPauseStatusEvent event,
                        Emitter<AppState> emit,
                          ) {
                          emit(state.copyWith(playPauseStatus: event.value));
                          }
                      FutureOr<void> _onSelectedStaffForEdit(
                        AppSelectedStaffForEditEvent event,
                        Emitter<AppState> emit,
                          ) {
                          emit(state.copyWith(selectedStaffForEdit: event.value));
                          }
                      FutureOr<void> _onUpdateBtnProps(
                        AppUpdateBtnPropsEvent event,
                        Emitter<AppState> emit,
                          ) {
                          emit(state.copyWith(updateBtnProps: event.value));
                          }



                              @override
                              AppState? fromJson(Map<String, dynamic> json) {
                                return AppState.fromMap(json);
                                }

                                @override
                                Map<String, dynamic>? toJson(AppState state) {
                                  return state.toMap();
                                  }
                                  }

