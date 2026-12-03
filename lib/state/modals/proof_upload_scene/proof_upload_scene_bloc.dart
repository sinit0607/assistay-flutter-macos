import 'dart:async';
import 'package:flutter/material.dart' hide Icons;
import 'package:equatable/equatable.dart';
import 'package:qlib/qlib.dart';
import
'package:flutter_bloc/flutter_bloc.dart';
import 'package:kuick_studio_export_flutter/core/closed_bloc_guard.dart';


import 'package:qlib/qlib.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:app_di/app_di.dart';
import 'package:kuick_studio_export_flutter/state/app/app_bloc.dart';
import 'package:app_router/app_router.dart';

part 'proof_upload_scene_event.dart';
part 'proof_upload_scene_state.dart';

class ProofUploadSceneBloc extends Bloc<ProofUploadSceneEvent,
  ProofUploadSceneState>
  with ClosedBlocGuard<ProofUploadSceneEvent, ProofUploadSceneState>,
    QEffectEmitter<ProofUploadSceneEvent, ProofUploadSceneState> {

      ProofUploadSceneBloc() : super(ProofUploadSceneState.initial()) {
      
            on<ProofUploadSceneTrigger4e158a95454a4cbbOnClickEvent>(_onTrigger4e158a95454a4cbbOnClick);
            on<ProofUploadSceneTrigger74496fd4f4354245OnClickEvent>(_onTrigger74496fd4f4354245OnClick);
            on<ProofUploadSceneTriggerb141a0a258024094OnClickEvent>(_onTriggerb141a0a258024094OnClick);
            on<ProofUploadSceneTrigger01A1AFCF7590775EB1280BA6893062CEOnClickEvent>(_onTrigger01A1AFCF7590775EB1280BA6893062CEOnClick);
            on<ProofUploadSceneTrigger01A1B034F6AA773599F393AD959313B4OnClickEvent>(_onTrigger01A1B034F6AA773599F393AD959313B4OnClick);
                }




                          FutureOr<void> _onTrigger4e158a95454a4cbbOnClick(
                            ProofUploadSceneTrigger4e158a95454a4cbbOnClickEvent event,
                            Emitter<ProofUploadSceneState> emit,
                              ) {
                                    emitEffect(const UiEffect.dismissModal());
 }
                          FutureOr<void> _onTrigger74496fd4f4354245OnClick(
                            ProofUploadSceneTrigger74496fd4f4354245OnClickEvent event,
                            Emitter<ProofUploadSceneState> emit,
                              ) async {
                                      var l_fileUploadRes = di<AppBloc>().state.fileUploadRes;
        var l_attachedmentDataObject = di<AppBloc>().state.attachedmentDataObject;
        var l_fileUploadResData = di<AppBloc>().state.fileUploadResData;
        var l_reqDetailsAttachments = di<AppBloc>().state.reqDetailsAttachments;
        var l_reqDetailsAttachmentsMetadatas = di<AppBloc>().state.reqDetailsAttachmentsMetadatas;
        var l_toast = di<AppBloc>().state.toast;
      final qUploadResult = await QUploadFile.upload(
        fileSource: null,
        pickerSource: QUploadPickerSource.camera,
        destination: QUploadDestination.apiCollection,
        uploadPath: '',
        uploadFileName: "image_bucket_file",
        mediaType: QUploadMediaType.video,
        imageConfig: null,
        videoConfig: QUploadVideoConfig(
        maxDurationSec: null,
        quality: QUploadVideoQuality.original,
        allowTrim: false,
        maxFileSizeMb: null,
      ),
        apiUrl: "${di<AppBloc>().state.baseUrl}/${((di<AppBloc>().state.loginData?.user?.role).toString() == ('user').toString()) ? 'service' : 'desk'}/requests/${di<AppBloc>().state.selectedReqDataObject?.id}/attachments",
        httpMethod: "POST",
        uploadType: "Multipart",
        headers: {
          'Authorization': (di<AppBloc>().state.token ?? '').toString(),
          'Cache-Control': "no-cache",
          'User-Agent': "KuickStudio/1.0",
          'Accept': "*/*",
          'Accept-Encoding': "gzip, deflate, br",
          'Connection': "keep-alive",
        },
        payload: {
          'file': di<AppBloc>().state.imageBucketFile,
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
        l_fileUploadRes = AppFileUploadRes.fromJsonValue((qJsonPath((data as dynamic), const <Object>['data']) ?? data));
        di<AppBloc>().add(AppFileUploadResEvent(l_fileUploadRes));
        l_attachedmentDataObject = (di<AppBloc>().state.attachedmentDataObject).copyWith(
          kind: (l_fileUploadRes?.data?.kind)?.toString() ?? '',
          name: (l_fileUploadRes?.data?.name)?.toString() ?? '',
          url: (l_fileUploadRes?.link?.url)?.toString() ?? '',
        );
        di<AppBloc>().add(AppAttachedmentDataObjectEvent(l_attachedmentDataObject));
        l_fileUploadResData = AppFileUploadResData.listFromJsonValue(pushEnd(l_fileUploadResData, l_attachedmentDataObject));
        di<AppBloc>().add(AppFileUploadResDataEvent(l_fileUploadResData));
      emitEffect(const UiEffect.dismissModal());
        l_reqDetailsAttachments = AppReqDetailsAttachments.listFromJsonValue(pushBeginning(l_reqDetailsAttachments, null));
        di<AppBloc>().add(AppReqDetailsAttachmentsEvent(l_reqDetailsAttachments));
        l_reqDetailsAttachmentsMetadatas = AppReqDetailsAttachmentsMetadatas.listFromJsonValue(pushBeginning(l_reqDetailsAttachmentsMetadatas, null));
        di<AppBloc>().add(AppReqDetailsAttachmentsMetadatasEvent(l_reqDetailsAttachmentsMetadatas));
        l_toast = (di<AppBloc>().state.toast).copyWith(
          msg: (qJsonPath((data as dynamic), const <Object>['data', 'msg']))?.toString() ?? '',
          status: (qJsonPath((data as dynamic), const <Object>['data', 'status']))?.toString() ?? '',
        );
        di<AppBloc>().add(AppToastEvent(l_toast));
      emitEffect(const UiEffect.toast(componentId: '01A187BA0501768FB4F22B7010E83351'));
      }
 }
                          FutureOr<void> _onTriggerb141a0a258024094OnClick(
                            ProofUploadSceneTriggerb141a0a258024094OnClickEvent event,
                            Emitter<ProofUploadSceneState> emit,
                              ) async {
                                      var l_fileUploadRes = di<AppBloc>().state.fileUploadRes;
        var l_attachedmentDataObject = di<AppBloc>().state.attachedmentDataObject;
        var l_fileUploadResData = di<AppBloc>().state.fileUploadResData;
        var l_reqDetailsAttachments = di<AppBloc>().state.reqDetailsAttachments;
        var l_reqDetailsAttachmentsMetadatas = di<AppBloc>().state.reqDetailsAttachmentsMetadatas;
        var l_toast = di<AppBloc>().state.toast;
      final qUploadResult = await QUploadFile.upload(
        fileSource: null,
        pickerSource: QUploadPickerSource.filePicker,
        destination: QUploadDestination.apiCollection,
        uploadPath: '',
        uploadFileName: "image_bucket_file",
        mediaType: QUploadMediaType.video,
        imageConfig: null,
        videoConfig: QUploadVideoConfig(
        maxDurationSec: null,
        quality: QUploadVideoQuality.original,
        allowTrim: false,
        maxFileSizeMb: null,
      ),
        apiUrl: "${di<AppBloc>().state.baseUrl}/${((di<AppBloc>().state.loginData?.user?.role).toString() == ('user').toString()) ? 'service' : 'desk'}/requests/${di<AppBloc>().state.selectedReqDataObject?.id}/attachments",
        httpMethod: "POST",
        uploadType: "Multipart",
        headers: {
          'Authorization': (di<AppBloc>().state.token ?? '').toString(),
        },
        payload: {
          'file': di<AppBloc>().state.imageBucketFile,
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
        l_fileUploadRes = AppFileUploadRes.fromJsonValue((qJsonPath((data as dynamic), const <Object>['data']) ?? data));
        di<AppBloc>().add(AppFileUploadResEvent(l_fileUploadRes));
        l_attachedmentDataObject = (di<AppBloc>().state.attachedmentDataObject).copyWith(
          kind: (l_fileUploadRes?.data?.kind)?.toString() ?? '',
          name: (l_fileUploadRes?.data?.name)?.toString() ?? '',
          url: (l_fileUploadRes?.link?.url)?.toString() ?? '',
        );
        di<AppBloc>().add(AppAttachedmentDataObjectEvent(l_attachedmentDataObject));
        l_fileUploadResData = AppFileUploadResData.listFromJsonValue(pushEnd(l_fileUploadResData, l_attachedmentDataObject));
        di<AppBloc>().add(AppFileUploadResDataEvent(l_fileUploadResData));
      emitEffect(const UiEffect.dismissModal());
        l_reqDetailsAttachments = AppReqDetailsAttachments.listFromJsonValue(pushBeginning(l_reqDetailsAttachments, null));
        di<AppBloc>().add(AppReqDetailsAttachmentsEvent(l_reqDetailsAttachments));
        l_reqDetailsAttachmentsMetadatas = AppReqDetailsAttachmentsMetadatas.listFromJsonValue(pushBeginning(l_reqDetailsAttachmentsMetadatas, null));
        di<AppBloc>().add(AppReqDetailsAttachmentsMetadatasEvent(l_reqDetailsAttachmentsMetadatas));
        l_reqDetailsAttachments = AppReqDetailsAttachments.listFromJsonValue(pushBeginning(l_reqDetailsAttachments, null));
        di<AppBloc>().add(AppReqDetailsAttachmentsEvent(l_reqDetailsAttachments));
        l_reqDetailsAttachmentsMetadatas = AppReqDetailsAttachmentsMetadatas.listFromJsonValue(qJsonPath((data as dynamic), const <Object>['data', 'data']));
        di<AppBloc>().add(AppReqDetailsAttachmentsMetadatasEvent(l_reqDetailsAttachmentsMetadatas));
        l_toast = (di<AppBloc>().state.toast).copyWith(
          msg: (qJsonPath((data as dynamic), const <Object>['data', 'msg']))?.toString() ?? '',
          status: (qJsonPath((data as dynamic), const <Object>['data', 'status']))?.toString() ?? '',
        );
        di<AppBloc>().add(AppToastEvent(l_toast));
      emitEffect(const UiEffect.toast(componentId: '01A187BA0501768FB4F22B7010E83351'));
      }
 }
                          FutureOr<void> _onTrigger01A1AFCF7590775EB1280BA6893062CEOnClick(
                            ProofUploadSceneTrigger01A1AFCF7590775EB1280BA6893062CEOnClickEvent event,
                            Emitter<ProofUploadSceneState> emit,
                              ) {
                                    di.get<AppRouter>().back();
 }
                          FutureOr<void> _onTrigger01A1B034F6AA773599F393AD959313B4OnClick(
                            ProofUploadSceneTrigger01A1B034F6AA773599F393AD959313B4OnClickEvent event,
                            Emitter<ProofUploadSceneState> emit,
                              ) {
                                    emitEffect(const UiEffect.dismissModal());
 }


                                  }

