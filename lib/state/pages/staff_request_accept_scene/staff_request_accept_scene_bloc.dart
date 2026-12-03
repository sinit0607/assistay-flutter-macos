import 'dart:async';
import 'package:flutter/material.dart' hide Icons;
import 'package:equatable/equatable.dart';
import 'package:qlib/qlib.dart';
import
'package:flutter_bloc/flutter_bloc.dart';
import 'package:kuick_studio_export_flutter/core/closed_bloc_guard.dart';


import 'package:kuick_studio_export_flutter/domain/usecases/id_complete_usecase.dart';
import 'package:kuick_studio_export_flutter/data/repositories/id_complete_repository_impl.dart';
import 'package:kuick_studio_export_flutter/core/api_result.dart';
import 'package:qlib/qlib.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:app_router/app_router.dart';
import 'package:app_di/app_di.dart';
import 'package:kuick_studio_export_flutter/state/app/app_bloc.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:kuick_studio_export_flutter/state/pages/staff_request_accept/staff_request_accept_bloc.dart';

part 'staff_request_accept_scene_event.dart';
part 'staff_request_accept_scene_state.dart';

class StaffRequestAcceptSceneBloc extends Bloc<StaffRequestAcceptSceneEvent,
  StaffRequestAcceptSceneState>
  with ClosedBlocGuard<StaffRequestAcceptSceneEvent, StaffRequestAcceptSceneState>,
    QEffectEmitter<StaffRequestAcceptSceneEvent, StaffRequestAcceptSceneState> {
    final StaffRequestAcceptBloc pageBloc;

      StaffRequestAcceptSceneBloc({
      
      required this.pageBloc,
      }) : super(StaffRequestAcceptSceneState.initial()) {
      
            on<StaffRequestAcceptSceneTrigger1f6b90cc248f4664OnClickEvent>(_onTrigger1f6b90cc248f4664OnClick);
            on<StaffRequestAcceptSceneTrigger27a9141ea0df4482OnClickEvent>(_onTrigger27a9141ea0df4482OnClick);
            on<StaffRequestAcceptSceneTrigger404a63cd77c34eb8OnClickEvent>(_onTrigger404a63cd77c34eb8OnClick);
            on<StaffRequestAcceptSceneTrigger72c8546297d34442OnClickEvent>(_onTrigger72c8546297d34442OnClick);
            on<StaffRequestAcceptSceneTrigger89c3ddaa8c4446ebOnClickEvent>(_onTrigger89c3ddaa8c4446ebOnClick);
            on<StaffRequestAcceptSceneTriggerf959dceac3e4401eOnClickEvent>(_onTriggerf959dceac3e4401eOnClick);
            on<StaffRequestAcceptSceneTrigger01A1AC1D946675EA8076EB13FF437226OnClickEvent>(_onTrigger01A1AC1D946675EA8076EB13FF437226OnClick);
            on<StaffRequestAcceptSceneTrigger01A1D594CBA57567A1E654A7AA2B5606OnClickEvent>(_onTrigger01A1D594CBA57567A1E654A7AA2B5606OnClick);
            on<StaffRequestAcceptSceneTrigger01A1DE414DD5747C95A2F2B4B5A627C7OnLoadEvent>(_onTrigger01A1DE414DD5747C95A2F2B4B5A627C7OnLoad);
              // Run onLoad trigger on initial mount (matching React's useEffect on mount)
              this.add(StaffRequestAcceptSceneTrigger01A1DE414DD5747C95A2F2B4B5A627C7OnLoadEvent());
                }




                          FutureOr<void> _onTrigger1f6b90cc248f4664OnClick(
                            StaffRequestAcceptSceneTrigger1f6b90cc248f4664OnClickEvent event,
                            Emitter<StaffRequestAcceptSceneState> emit,
                              ) {
                                    emitEffect(const UiEffect.bottomSheet(componentId: '01A1B067E3C67F2A931A1902E70C7EEF'));
 }
                          FutureOr<void> _onTrigger27a9141ea0df4482OnClick(
                            StaffRequestAcceptSceneTrigger27a9141ea0df4482OnClickEvent event,
                            Emitter<StaffRequestAcceptSceneState> emit,
                              ) {
                                    emitEffect(const UiEffect.bottomSheet(componentId: '01A1B052C55474539E3EBD4408B0B4D7'));
 }
                          FutureOr<void> _onTrigger404a63cd77c34eb8OnClick(
                            StaffRequestAcceptSceneTrigger404a63cd77c34eb8OnClickEvent event,
                            Emitter<StaffRequestAcceptSceneState> emit,
                              ) async {
                                      var l_toast = di<AppBloc>().state.toast;
  dynamic idCompleteResult;
        idCompleteResult = await IdCompleteUseCase(repository: IdCompleteRepositoryImpl()).call(
          {},
          headers: {
              "Authorization": "Bearer ${di<AppBloc>().state.token}",
              "Cache-Control": "no-cache",
              "User-Agent": "KuickStudio/1.0",
              "Accept": "*/*",
              "Accept-Encoding": "gzip, deflate, br",
              "Connection": "keep-alive"
            },
          dynamicUrl: "${di<AppBloc>().state.baseUrl}/desk/requests/${di<AppBloc>().state.selectedReqDataObject?.id}/complete",
        );
      if ((((idCompleteResult?.statusCode ?? qJsonPath((idCompleteResult.dataOrNull as dynamic), const <Object>['statusCode']))).toString() == (200).toString())) {
      if (((qJsonPath((idCompleteResult.dataOrNull as dynamic), const <Object>['data', 'status'])).toString() == ('success').toString())) {
      di.get<AppRouter>().toNamed('staff-home', data: {"allowBackNavigation":true});
      }
      }
      else {
        l_toast = (di<AppBloc>().state.toast).copyWith(
          msg: (qJsonPath((idCompleteResult.dataOrNull as dynamic), const <Object>['data', 'msg']))?.toString() ?? '',
          status: (qJsonPath((idCompleteResult.dataOrNull as dynamic), const <Object>['data', 'status']))?.toString() ?? '',
        );
        di<AppBloc>().add(AppToastEvent(l_toast));
      emitEffect(const UiEffect.toast(componentId: '01A187BA0501768FB4F22B7010E83351'));
      }
 }
                          FutureOr<void> _onTrigger72c8546297d34442OnClick(
                            StaffRequestAcceptSceneTrigger72c8546297d34442OnClickEvent event,
                            Emitter<StaffRequestAcceptSceneState> emit,
                              ) {
                                    if (((event.item?.kind).toString() == ('image').toString())) {
      emitEffect(UiEffect.dialog(componentId: '01A1D54583B17D33AB28B5AA5E8253C2', payload: {'link': di<AppBloc>().state.fileUploadResData?.elementAtOrNull((event.itemIndex ?? 0))?.url?.toString() ?? '', 'imageFileName': event.item?['name']?.toString() ?? ''}));
      }
      else if (((event.item?.kind).toString() == ('video').toString())) {
      emitEffect(UiEffect.dialog(componentId: '01A1D5500E81715B96FB44D24CC3E296', payload: {'url': di<AppBloc>().state.fileUploadResData?.elementAtOrNull((event.itemIndex ?? 0))?.url?.toString() ?? '', 'videoFileName': event.item?['name']?.toString() ?? ''}));
      }
      else {
      emitEffect(UiEffect.dialog(componentId: '01A1D55499907044AD097FF7CC740251', payload: {'url': di<AppBloc>().state.fileUploadResData?.elementAtOrNull((event.itemIndex ?? 0))?.url?.toString() ?? '', 'audioFileName': event.item?['name']?.toString() ?? ''}));
      }
 }
                          FutureOr<void> _onTrigger89c3ddaa8c4446ebOnClick(
                            StaffRequestAcceptSceneTrigger89c3ddaa8c4446ebOnClickEvent event,
                            Emitter<StaffRequestAcceptSceneState> emit,
                              ) {
                                    emitEffect(const UiEffect.bottomSheet(componentId: '01A1AF7371687C22B27BBEA423CCF2CD'));
 }
                          FutureOr<void> _onTriggerf959dceac3e4401eOnClick(
                            StaffRequestAcceptSceneTriggerf959dceac3e4401eOnClickEvent event,
                            Emitter<StaffRequestAcceptSceneState> emit,
                              ) {
                                    di.get<AppRouter>().back();
 }
                          FutureOr<void> _onTrigger01A1AC1D946675EA8076EB13FF437226OnClick(
                            StaffRequestAcceptSceneTrigger01A1AC1D946675EA8076EB13FF437226OnClickEvent event,
                            Emitter<StaffRequestAcceptSceneState> emit,
                              ) async {
                                      var l_fileUploadedStatus = pageBloc.state.fileUploadedStatus;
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
          'file': pageBloc.state.uploadedVideoFile,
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
        pageBloc.add(StaffRequestAcceptFileUploadedStatusEvent(l_fileUploadedStatus));
      }
 }
                          FutureOr<void> _onTrigger01A1D594CBA57567A1E654A7AA2B5606OnClick(
                            StaffRequestAcceptSceneTrigger01A1D594CBA57567A1E654A7AA2B5606OnClickEvent event,
                            Emitter<StaffRequestAcceptSceneState> emit,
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
                            StaffRequestAcceptSceneTrigger01A1DE414DD5747C95A2F2B4B5A627C7OnLoadEvent event,
                            Emitter<StaffRequestAcceptSceneState> emit,
                              ) {
                                    if ((qIsSet(pageBloc.state.fileUploadedStatus))) {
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

