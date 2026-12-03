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

part 'proof_upload_photo_scene_event.dart';
part 'proof_upload_photo_scene_state.dart';

class ProofUploadPhotoSceneBloc extends Bloc<ProofUploadPhotoSceneEvent,
  ProofUploadPhotoSceneState>
  with ClosedBlocGuard<ProofUploadPhotoSceneEvent, ProofUploadPhotoSceneState>,
    QEffectEmitter<ProofUploadPhotoSceneEvent, ProofUploadPhotoSceneState> {

      ProofUploadPhotoSceneBloc() : super(ProofUploadPhotoSceneState.initial()) {
      
            on<ProofUploadPhotoSceneTrigger0b94015a14ef4915OnClickEvent>(_onTrigger0b94015a14ef4915OnClick);
            on<ProofUploadPhotoSceneTrigger2e837ee8b2aa4e4dOnClickEvent>(_onTrigger2e837ee8b2aa4e4dOnClick);
            on<ProofUploadPhotoSceneTrigger6e7768890b974925OnClickEvent>(_onTrigger6e7768890b974925OnClick);
                }




                          FutureOr<void> _onTrigger0b94015a14ef4915OnClick(
                            ProofUploadPhotoSceneTrigger0b94015a14ef4915OnClickEvent event,
                            Emitter<ProofUploadPhotoSceneState> emit,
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
        mediaType: QUploadMediaType.image,
        imageConfig: QUploadImageConfig(
        maxResolution: QUploadImageMaxResolution.original,
        compressionQuality: 0.75,
        outputFormat: QUploadImageOutputFormat.original,
        allowCrop: false,
        cropAspectRatio: QUploadCropAspectRatio.free,
        maxFileSizeMb: null,
      ),
        videoConfig: null,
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
      if (((qJsonPath((data as dynamic), const <Object>['data', 'status'])).toString() == ('success').toString())) {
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
        l_reqDetailsAttachments = AppReqDetailsAttachments.listFromJsonValue(pushEnd(l_reqDetailsAttachments, null));
        di<AppBloc>().add(AppReqDetailsAttachmentsEvent(l_reqDetailsAttachments));
        l_reqDetailsAttachmentsMetadatas = AppReqDetailsAttachmentsMetadatas.listFromJsonValue(pushEnd(l_reqDetailsAttachmentsMetadatas, null));
        di<AppBloc>().add(AppReqDetailsAttachmentsMetadatasEvent(l_reqDetailsAttachmentsMetadatas));
        l_toast = (di<AppBloc>().state.toast).copyWith(
          msg: (qJsonPath((data as dynamic), const <Object>['data', 'msg']))?.toString() ?? '',
          status: (qJsonPath((data as dynamic), const <Object>['data', 'status']))?.toString() ?? '',
        );
        di<AppBloc>().add(AppToastEvent(l_toast));
      emitEffect(const UiEffect.toast(componentId: '01A187BA0501768FB4F22B7010E83351'));
      emitEffect(const UiEffect.dismissModal());
      }
      }
 }
                          FutureOr<void> _onTrigger2e837ee8b2aa4e4dOnClick(
                            ProofUploadPhotoSceneTrigger2e837ee8b2aa4e4dOnClickEvent event,
                            Emitter<ProofUploadPhotoSceneState> emit,
                              ) async {
                                      var l_fileUploadRes = di<AppBloc>().state.fileUploadRes;
        var l_attachedmentDataObject = di<AppBloc>().state.attachedmentDataObject;
        var l_fileUploadResData = di<AppBloc>().state.fileUploadResData;
        var l_reqDetailsAttachments = di<AppBloc>().state.reqDetailsAttachments;
        var l_reqDetailsAttachmentsMetadatas = di<AppBloc>().state.reqDetailsAttachmentsMetadatas;
        var l_toast = di<AppBloc>().state.toast;
      final qUploadResult = await QUploadFile.upload(
        fileSource: null,
        pickerSource: QUploadPickerSource.gallery,
        destination: QUploadDestination.apiCollection,
        uploadPath: '',
        uploadFileName: "image_bucket_file",
        mediaType: QUploadMediaType.image,
        imageConfig: QUploadImageConfig(
        maxResolution: QUploadImageMaxResolution.original,
        compressionQuality: 0.75,
        outputFormat: QUploadImageOutputFormat.original,
        allowCrop: false,
        cropAspectRatio: QUploadCropAspectRatio.free,
        maxFileSizeMb: null,
      ),
        videoConfig: null,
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
      if (((qJsonPath((data as dynamic), const <Object>['data', 'status'])).toString() == ('success').toString())) {
        l_fileUploadRes = AppFileUploadRes.fromJsonValue((qJsonPath((data as dynamic), const <Object>['data']) ?? data));
        di<AppBloc>().add(AppFileUploadResEvent(l_fileUploadRes));
        l_attachedmentDataObject = (di<AppBloc>().state.attachedmentDataObject).copyWith(
          kind: (l_fileUploadRes?.data?.kind)?.toString() ?? '',
          url: (l_fileUploadRes?.link?.url)?.toString() ?? '',
          name: (l_fileUploadRes?.data?.name)?.toString() ?? '',
        );
        di<AppBloc>().add(AppAttachedmentDataObjectEvent(l_attachedmentDataObject));
        l_fileUploadResData = AppFileUploadResData.listFromJsonValue(pushEnd(l_fileUploadResData, l_attachedmentDataObject));
        di<AppBloc>().add(AppFileUploadResDataEvent(l_fileUploadResData));
        l_reqDetailsAttachments = AppReqDetailsAttachments.listFromJsonValue(pushBeginning(l_reqDetailsAttachments, null));
        di<AppBloc>().add(AppReqDetailsAttachmentsEvent(l_reqDetailsAttachments));
        l_reqDetailsAttachmentsMetadatas = AppReqDetailsAttachmentsMetadatas.listFromJsonValue(pushBeginning(l_reqDetailsAttachmentsMetadatas, null));
        di<AppBloc>().add(AppReqDetailsAttachmentsMetadatasEvent(l_reqDetailsAttachmentsMetadatas));
      emitEffect(const UiEffect.dismissModal());
        l_toast = (di<AppBloc>().state.toast).copyWith(
          msg: (qJsonPath((data as dynamic), const <Object>['data', 'msg']))?.toString() ?? '',
          status: (qJsonPath((data as dynamic), const <Object>['data', 'status']))?.toString() ?? '',
        );
        di<AppBloc>().add(AppToastEvent(l_toast));
      emitEffect(const UiEffect.toast(componentId: '01A187BA0501768FB4F22B7010E83351'));
      }
      }
 }
                          FutureOr<void> _onTrigger6e7768890b974925OnClick(
                            ProofUploadPhotoSceneTrigger6e7768890b974925OnClickEvent event,
                            Emitter<ProofUploadPhotoSceneState> emit,
                              ) {
                                    emitEffect(const UiEffect.dismissModal());
 }


                                  }

