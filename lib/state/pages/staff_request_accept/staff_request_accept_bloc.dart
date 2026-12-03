import 'dart:async';
import 'package:flutter/material.dart' hide Icons;
import 'package:equatable/equatable.dart';
import 'package:kuick_studio_export_flutter/state/pages/staff_request_accept/models/staff_request_accept_file_uploaded_status.dart';
import 'package:qlib/qlib.dart';
export 'package:kuick_studio_export_flutter/state/pages/staff_request_accept/models/staff_request_accept_file_uploaded_status.dart';
import
'package:flutter_bloc/flutter_bloc.dart';
import 'package:kuick_studio_export_flutter/core/closed_bloc_guard.dart';


import 'package:kuick_studio_export_flutter/domain/usecases/id_complete_usecase.dart';
import 'package:kuick_studio_export_flutter/data/repositories/id_complete_repository_impl.dart';
import 'package:kuick_studio_export_flutter/core/api_result.dart';
import 'package:qlib/qlib.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:app_di/app_di.dart';
import 'package:kuick_studio_export_flutter/state/app/app_bloc.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:flutter/foundation.dart' show kIsWeb;

part 'staff_request_accept_event.dart';
part 'staff_request_accept_state.dart';

class StaffRequestAcceptBloc extends Bloc<StaffRequestAcceptEvent,
  StaffRequestAcceptState>
  with ClosedBlocGuard<StaffRequestAcceptEvent, StaffRequestAcceptState>,
    QEffectEmitter<StaffRequestAcceptEvent, StaffRequestAcceptState> {

      StaffRequestAcceptBloc() : super(StaffRequestAcceptState.initial()) {
      
          on<StaffRequestAcceptCurrentSceneEvent>(_onCurrentScene);
          on<StaffRequestAcceptMarkAsCompletedBtnEvent>(_onMarkAsCompletedBtn);
          on<StaffRequestAcceptUploadedVideoFileEvent>(_onUploadedVideoFile);
          on<StaffRequestAcceptFileUploadedStatusEvent>(_onFileUploadedStatus);
            on<StaffRequestAcceptTrigger01A1AC1D946675EA8076EB13FF437226OnClickEvent>(_onTrigger01A1AC1D946675EA8076EB13FF437226OnClick);
            on<StaffRequestAcceptTrigger01A1D594CBA57567A1E654A7AA2B5606OnClickEvent>(_onTrigger01A1D594CBA57567A1E654A7AA2B5606OnClick);
            on<StaffRequestAcceptTrigger01A1DE414DD5747C95A2F2B4B5A627C7OnLoadEvent>(_onTrigger01A1DE414DD5747C95A2F2B4B5A627C7OnLoad);
              // Run onLoad trigger on initial mount (matching React's useEffect on mount)
              this.add(StaffRequestAcceptTrigger01A1DE414DD5747C95A2F2B4B5A627C7OnLoadEvent());
                }



                      FutureOr<void> _onCurrentScene(
                        StaffRequestAcceptCurrentSceneEvent event,
                        Emitter<StaffRequestAcceptState> emit,
                          ) {
                          emit(state.copyWith(currentScene: event.value));
                          }
                      FutureOr<void> _onMarkAsCompletedBtn(
                        StaffRequestAcceptMarkAsCompletedBtnEvent event,
                        Emitter<StaffRequestAcceptState> emit,
                          ) {
                          emit(state.copyWith(markAsCompletedBtn: event.value));
                          }
                      FutureOr<void> _onUploadedVideoFile(
                        StaffRequestAcceptUploadedVideoFileEvent event,
                        Emitter<StaffRequestAcceptState> emit,
                          ) {
                          emit(state.copyWith(uploadedVideoFile: event.value));
                          }
                      FutureOr<void> _onFileUploadedStatus(
                        StaffRequestAcceptFileUploadedStatusEvent event,
                        Emitter<StaffRequestAcceptState> emit,
                          ) {
                          emit(state.copyWith(fileUploadedStatus: event.value));
                          }

                          FutureOr<void> _onTrigger01A1AC1D946675EA8076EB13FF437226OnClick(
                            StaffRequestAcceptTrigger01A1AC1D946675EA8076EB13FF437226OnClickEvent event,
                            Emitter<StaffRequestAcceptState> emit,
                              ) async {
                                      var l_fileUploadedStatus = state.fileUploadedStatus;
      final qUploadResult = await QUploadFile.upload(
        fileSource: null,
        pickerSource: QUploadPickerSource.gallery,
        destination: QUploadDestination.apiCollection,
        uploadPath: '',
        uploadFileName: "uploaded_video_file",
        mediaType: QUploadMediaType.video,
        imageConfig: null,
        videoConfig: QUploadVideoConfig(
        maxDurationSec: null,
        quality: QUploadVideoQuality.original,
        allowTrim: false,
        maxFileSizeMb: null,
      ),
        apiUrl: "${di<AppBloc>().state.baseUrl}/service/requests/${di<AppBloc>().state.selectedReqDataObject?.id}/attachments",
        httpMethod: "GET",
        uploadType: "Multipart",
        headers: {
          'Authorization': 'Bearer ${di<AppBloc>().state.token}',
        },
        payload: {
          'file': state.uploadedVideoFile,
          'duration': 5,
        },
        fileFieldName: "file",
        base64FileNameKey: "fileName",
        base64MimeTypeKey: "mimeType",
        jsonPath: "\$.",
      );
      final data = qUploadResult;
      final file_upload_res = qUploadResult;
      if (((qJsonPath((data as dynamic), const <Object>['success'])).toString() == (true).toString())) {
        l_fileUploadedStatus = StaffRequestAcceptFileUploadedStatus.fromJsonValue((qJsonPath((data as dynamic), const <Object>['data']) ?? data));
        emit(state.copyWith(fileUploadedStatus: l_fileUploadedStatus));
      }
 }
                          FutureOr<void> _onTrigger01A1D594CBA57567A1E654A7AA2B5606OnClick(
                            StaffRequestAcceptTrigger01A1D594CBA57567A1E654A7AA2B5606OnClickEvent event,
                            Emitter<StaffRequestAcceptState> emit,
                              ) async {
                                    final urlStr = ("")?.toString() ?? "";
      if (urlStr.isNotEmpty) {
        final Uri uri = Uri.parse(urlStr);
        try {
          await launchUrl(
            uri,
            mode: kIsWeb ? LaunchMode.platformDefault : LaunchMode.inAppWebView,
            webViewConfiguration: const WebViewConfiguration(),
            webOnlyWindowName: '_self',
          );
        } catch (_) {}
      }
 }
                          FutureOr<void> _onTrigger01A1DE414DD5747C95A2F2B4B5A627C7OnLoad(
                            StaffRequestAcceptTrigger01A1DE414DD5747C95A2F2B4B5A627C7OnLoadEvent event,
                            Emitter<StaffRequestAcceptState> emit,
                              ) {
                                    if ((qIsSet(state.fileUploadedStatus))) {
      emitEffect(const UiEffect.dialog(componentId: '01A18C3D6B7A79F5AD3122B58F2A8974'));
      }
      else if ((false /* [engine:TODO condition operator: contains] */)) {
      emitEffect(const UiEffect.dialog(componentId: '01A18C3D6B7A79F5AD3122B58F2A8974'));
      }
      else {
      emitEffect(const UiEffect.dialog(componentId: '01A18C3D6B7A79F5AD3122B58F2A8974'));
      }
 }


                                  }

