import 'dart:async';
import 'package:flutter/material.dart' hide Icons;
import 'package:equatable/equatable.dart';
import 'package:qlib/qlib.dart';
import
'package:flutter_bloc/flutter_bloc.dart';
import 'package:kuick_studio_export_flutter/core/closed_bloc_guard.dart';


import 'package:kuick_studio_export_flutter/domain/usecases/requests_id_get_usecase.dart';
import 'package:kuick_studio_export_flutter/data/repositories/requests_id_get_repository_impl.dart';
import 'package:kuick_studio_export_flutter/core/api_result.dart';
import 'package:kuick_studio_export_flutter/domain/usecases/id_attachments_usecase.dart';
import 'package:kuick_studio_export_flutter/data/repositories/id_attachments_repository_impl.dart';
import 'package:qlib/qlib.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:app_di/app_di.dart';
import 'package:kuick_studio_export_flutter/state/app/app_bloc.dart';

part 'request_detail_bs_scene_event.dart';
part 'request_detail_bs_scene_state.dart';

class RequestDetailBSSceneBloc extends Bloc<RequestDetailBSSceneEvent,
  RequestDetailBSSceneState>
  with ClosedBlocGuard<RequestDetailBSSceneEvent, RequestDetailBSSceneState>,
    QEffectEmitter<RequestDetailBSSceneEvent, RequestDetailBSSceneState> {

      RequestDetailBSSceneBloc() : super(RequestDetailBSSceneState.initial()) {
      
            on<RequestDetailBSSceneTrigger16f33649edf9498cOnClickEvent>(_onTrigger16f33649edf9498cOnClick);
            on<RequestDetailBSSceneTrigger200e4bdeb0ce416eOnClickEvent>(_onTrigger200e4bdeb0ce416eOnClick);
            on<RequestDetailBSSceneTrigger556f03e474944c7cOnClickEvent>(_onTrigger556f03e474944c7cOnClick);
            on<RequestDetailBSSceneTrigger5d77a24c64dd45faOnLoadEvent>(_onTrigger5d77a24c64dd45faOnLoad);
            on<RequestDetailBSSceneTrigger634ceed85a554481OnClickEvent>(_onTrigger634ceed85a554481OnClick);
            on<RequestDetailBSSceneTrigger727166d18876460eOnClickEvent>(_onTrigger727166d18876460eOnClick);
            on<RequestDetailBSSceneTrigger9b1531a883f6452fOnClickEvent>(_onTrigger9b1531a883f6452fOnClick);
            on<RequestDetailBSSceneTriggerabd88420028d4fe5OnClickEvent>(_onTriggerabd88420028d4fe5OnClick);
            on<RequestDetailBSSceneTriggerea0066bda070428eOnClickEvent>(_onTriggerea0066bda070428eOnClick);
            on<RequestDetailBSSceneTrigger01A196A481E57D768EBBC9278A84E5FFOnLoadEvent>(_onTrigger01A196A481E57D768EBBC9278A84E5FFOnLoad);
            on<RequestDetailBSSceneTrigger01A1DE037B2D706C83F946C4EC970C83OnClickEvent>(_onTrigger01A1DE037B2D706C83F946C4EC970C83OnClick);
              // Run onLoad trigger on initial mount (matching React's useEffect on mount)
              this.add(RequestDetailBSSceneTrigger5d77a24c64dd45faOnLoadEvent());
              // Run onLoad trigger on initial mount (matching React's useEffect on mount)
              this.add(RequestDetailBSSceneTrigger01A196A481E57D768EBBC9278A84E5FFOnLoadEvent());
                }




                          FutureOr<void> _onTrigger16f33649edf9498cOnClick(
                            RequestDetailBSSceneTrigger16f33649edf9498cOnClickEvent event,
                            Emitter<RequestDetailBSSceneState> emit,
                              ) {
                                    emitEffect(const UiEffect.dismissModal());
 }
                          FutureOr<void> _onTrigger200e4bdeb0ce416eOnClick(
                            RequestDetailBSSceneTrigger200e4bdeb0ce416eOnClickEvent event,
                            Emitter<RequestDetailBSSceneState> emit,
                              ) {
                                      var l_selectedReqDataObject = di<AppBloc>().state.selectedReqDataObject;
        l_selectedReqDataObject = AppSelectedReqDataObject.fromJsonValue(di<AppBloc>().state.usersReqDetailsData);
        di<AppBloc>().add(AppSelectedReqDataObjectEvent(l_selectedReqDataObject));
      emitEffect(const UiEffect.dialog(componentId: '01A1AF7371687C22B27BBEA423CCF2CD'));
 }
                          FutureOr<void> _onTrigger556f03e474944c7cOnClick(
                            RequestDetailBSSceneTrigger556f03e474944c7cOnClickEvent event,
                            Emitter<RequestDetailBSSceneState> emit,
                              ) {
                                    if (((event.item?.kind).toString() == ('image').toString())) {
      emitEffect(UiEffect.dialog(componentId: '01A1D54583B17D33AB28B5AA5E8253C2', payload: {'link': di<AppBloc>().state.reqDetailsAttachments?.elementAtOrNull((event.itemIndex ?? 0))?.url?.toString() ?? '', 'imageFileName': event.item?['name']?.toString() ?? ''}));
      }
      else if (((event.item?.kind).toString() == ('video').toString())) {
      emitEffect(UiEffect.dialog(componentId: '01A1D5500E81715B96FB44D24CC3E296', payload: {'url': di<AppBloc>().state.reqDetailsAttachments?.elementAtOrNull((event.itemIndex ?? 0))?.url?.toString() ?? '', 'videoFileName': event.item?['name']?.toString() ?? ''}));
      }
      else {
      emitEffect(const UiEffect.dialog(componentId: '01A1D55499907044AD097FF7CC740251'));
      }
 }
                          FutureOr<void> _onTrigger5d77a24c64dd45faOnLoad(
                            RequestDetailBSSceneTrigger5d77a24c64dd45faOnLoadEvent event,
                            Emitter<RequestDetailBSSceneState> emit,
                              ) {
                                    _executeV5d77a24c64dd45faOnLoadParallel1(event, emit);
 }
                          FutureOr<void> _onTrigger634ceed85a554481OnClick(
                            RequestDetailBSSceneTrigger634ceed85a554481OnClickEvent event,
                            Emitter<RequestDetailBSSceneState> emit,
                              ) {
                                    emitEffect(const UiEffect.dismissModal());
 }
                          FutureOr<void> _onTrigger727166d18876460eOnClick(
                            RequestDetailBSSceneTrigger727166d18876460eOnClickEvent event,
                            Emitter<RequestDetailBSSceneState> emit,
                              ) {
                                    emitEffect(const UiEffect.dismissModal());
 }
                          FutureOr<void> _onTrigger9b1531a883f6452fOnClick(
                            RequestDetailBSSceneTrigger9b1531a883f6452fOnClickEvent event,
                            Emitter<RequestDetailBSSceneState> emit,
                              ) {
                                      var l_selectedReqDataObject = di<AppBloc>().state.selectedReqDataObject;
        l_selectedReqDataObject = AppSelectedReqDataObject.fromJsonValue(di<AppBloc>().state.usersReqDetailsData);
        di<AppBloc>().add(AppSelectedReqDataObjectEvent(l_selectedReqDataObject));
      emitEffect(const UiEffect.bottomSheet(componentId: '01A1B052C55474539E3EBD4408B0B4D7'));
 }
                          FutureOr<void> _onTriggerabd88420028d4fe5OnClick(
                            RequestDetailBSSceneTriggerabd88420028d4fe5OnClickEvent event,
                            Emitter<RequestDetailBSSceneState> emit,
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
                          FutureOr<void> _onTriggerea0066bda070428eOnClick(
                            RequestDetailBSSceneTriggerea0066bda070428eOnClickEvent event,
                            Emitter<RequestDetailBSSceneState> emit,
                              ) {
                                      var l_selectedReqDataObject = di<AppBloc>().state.selectedReqDataObject;
        l_selectedReqDataObject = AppSelectedReqDataObject.fromJsonValue(di<AppBloc>().state.usersReqDetailsData);
        di<AppBloc>().add(AppSelectedReqDataObjectEvent(l_selectedReqDataObject));
      emitEffect(const UiEffect.dialog(componentId: '01A1B067E3C67F2A931A1902E70C7EEF'));
 }
                          FutureOr<void> _onTrigger01A196A481E57D768EBBC9278A84E5FFOnLoad(
                            RequestDetailBSSceneTrigger01A196A481E57D768EBBC9278A84E5FFOnLoadEvent event,
                            Emitter<RequestDetailBSSceneState> emit,
                              ) async {
                                      var l_usersReqDetailsData = di<AppBloc>().state.usersReqDetailsData;
  dynamic requestsIdGetResult;
        requestsIdGetResult = await RequestsIdGetUseCase(repository: RequestsIdGetRepositoryImpl()).call(
          {},
          headers: {
              "Authorization": "Bearer ${di<AppBloc>().state.token}"
            },
          dynamicUrl: "${di<AppBloc>().state.baseUrl}/service/requests/${di<AppBloc>().state.reqDetailsClickedId}",
        );
      if ((((requestsIdGetResult?.statusCode ?? qJsonPath((requestsIdGetResult.dataOrNull as dynamic), const <Object>['statusCode']))).toString() == (200).toString())) {
        l_usersReqDetailsData = AppUsersReqDetailsData.fromJsonValue(qJsonPath((requestsIdGetResult.dataOrNull as dynamic), const <Object>['data', 'data']));
        di<AppBloc>().add(AppUsersReqDetailsDataEvent(l_usersReqDetailsData));
      }
 }
                          FutureOr<void> _onTrigger01A1DE037B2D706C83F946C4EC970C83OnClick(
                            RequestDetailBSSceneTrigger01A1DE037B2D706C83F946C4EC970C83OnClickEvent event,
                            Emitter<RequestDetailBSSceneState> emit,
                              ) {
                                    if (((event.item?.kind).toString() == ('image').toString())) {
      emitEffect(const UiEffect.dialog(componentId: '01A1D54583B17D33AB28B5AA5E8253C2'));
      }
      else if (((event.item?.kind).toString() == ('video').toString())) {
      emitEffect(const UiEffect.dialog(componentId: '01A1D545DEC47D6B85D3D38BF434D442'));
      }
      else {
      emitEffect(const UiEffect.dialog(componentId: '01A1D55499907044AD097FF7CC740251'));
      }
 }

                                Future<void> _executeV5d77a24c64dd45faOnLoadParallel1(RequestDetailBSSceneTrigger5d77a24c64dd45faOnLoadEvent event, Emitter<RequestDetailBSSceneState> emit) async {
        var l_usersReqDetailsData = di<AppBloc>().state.usersReqDetailsData;
        var l_reqDetailsAttachments = di<AppBloc>().state.reqDetailsAttachments;
        var l_reqDetailsAttachmentsMetadatas = di<AppBloc>().state.reqDetailsAttachmentsMetadatas;
  dynamic requestsIdGetResult;
  dynamic idAttachmentsResult;
      Future(() async {
        requestsIdGetResult = await RequestsIdGetUseCase(repository: RequestsIdGetRepositoryImpl()).call(
        {},
        headers: {
        "Authorization": "Bearer ${di<AppBloc>().state.token}"
        },
        dynamicUrl: "${di<AppBloc>().state.baseUrl}/${((di<AppBloc>().state.loginData?.user?.role).toString() == ('user').toString()) ? 'service' : ((di<AppBloc>().state.loginData?.user?.role).toString() == ('admin').toString()) ? 'service' : 'desk'}/requests/${di<AppBloc>().state.reqDetailsClickedId}",
        );
        if ((((requestsIdGetResult?.statusCode ?? qJsonPath((requestsIdGetResult.dataOrNull as dynamic), const <Object>['statusCode']))).toString() == (200).toString())) {
        if (((qJsonPath((requestsIdGetResult.dataOrNull as dynamic), const <Object>['data', 'status'])).toString() == ('success').toString())) {
        l_usersReqDetailsData = AppUsersReqDetailsData.fromJsonValue(qJsonPath((requestsIdGetResult.dataOrNull as dynamic), const <Object>['data', 'data']));
        di<AppBloc>().add(AppUsersReqDetailsDataEvent(l_usersReqDetailsData));
        }
        }
      });
      Future(() async {
        idAttachmentsResult = await IdAttachmentsUseCase(repository: IdAttachmentsRepositoryImpl()).call(
        {},
        headers: {
        "Authorization": "Bearer ${di<AppBloc>().state.token}"
        },
        dynamicUrl: "${di<AppBloc>().state.baseUrl}/${((di<AppBloc>().state.loginData?.user?.role).toString() == ('user').toString()) ? 'service' : ((di<AppBloc>().state.loginData?.user?.role).toString() == ('admin').toString()) ? 'service' : 'desk'}/requests/${di<AppBloc>().state.reqDetailsClickedId}/attachments",
        );
        if ((((idAttachmentsResult?.statusCode ?? qJsonPath((idAttachmentsResult.dataOrNull as dynamic), const <Object>['statusCode']))).toString() == (200).toString())) {
        if (((qJsonPath((idAttachmentsResult.dataOrNull as dynamic), const <Object>['data', 'status'])).toString() == ('success').toString())) {
        l_reqDetailsAttachments = AppReqDetailsAttachments.listFromJsonValue(qJsonPath((idAttachmentsResult.dataOrNull as dynamic), const <Object>['data', 'links']));
        di<AppBloc>().add(AppReqDetailsAttachmentsEvent(l_reqDetailsAttachments));
        l_reqDetailsAttachmentsMetadatas = AppReqDetailsAttachmentsMetadatas.listFromJsonValue(qJsonPath((idAttachmentsResult.dataOrNull as dynamic), const <Object>['data', 'data']));
        di<AppBloc>().add(AppReqDetailsAttachmentsMetadatasEvent(l_reqDetailsAttachmentsMetadatas));
        }
        }
      });
  }

                                  }

