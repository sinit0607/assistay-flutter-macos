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
import 'package:kuick_studio_export_flutter/domain/usecases/id_complete_post_usecase.dart';
import 'package:kuick_studio_export_flutter/data/repositories/id_complete_post_repository_impl.dart';
import 'package:kuick_studio_export_flutter/domain/usecases/id_cancel_usecase.dart';
import 'package:kuick_studio_export_flutter/data/repositories/id_cancel_repository_impl.dart';
import 'package:app_router/app_router.dart';
import 'package:app_di/app_di.dart';
import 'package:kuick_studio_export_flutter/state/app/app_bloc.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:qlib/qlib.dart';
import 'package:kuick_studio_export_flutter/domain/usecases/id_complete_usecase.dart';
import 'package:kuick_studio_export_flutter/data/repositories/id_complete_repository_impl.dart';

part 'request_page_new_scene_event.dart';
part 'request_page_new_scene_state.dart';

class RequestPageNewSceneBloc extends Bloc<RequestPageNewSceneEvent,
  RequestPageNewSceneState>
  with ClosedBlocGuard<RequestPageNewSceneEvent, RequestPageNewSceneState>,
    QEffectEmitter<RequestPageNewSceneEvent, RequestPageNewSceneState> {

      RequestPageNewSceneBloc() : super(RequestPageNewSceneState.initial()) {
      
            on<RequestPageNewSceneTrigger1075ade4012044edOnClickEvent>(_onTrigger1075ade4012044edOnClick);
            on<RequestPageNewSceneTrigger3d1f71856f384c7dOnClickEvent>(_onTrigger3d1f71856f384c7dOnClick);
            on<RequestPageNewSceneTrigger75fdab1af12b4c58OnClickEvent>(_onTrigger75fdab1af12b4c58OnClick);
            on<RequestPageNewSceneTriggera78a7923a1574859OnClickEvent>(_onTriggera78a7923a1574859OnClick);
            on<RequestPageNewSceneTriggerd8375e38c0d54201OnClickEvent>(_onTriggerd8375e38c0d54201OnClick);
            on<RequestPageNewSceneTriggerf166cd716518406bOnClickEvent>(_onTriggerf166cd716518406bOnClick);
            on<RequestPageNewSceneTriggerf405b0decf004c33OnLoadEvent>(_onTriggerf405b0decf004c33OnLoad);
            on<RequestPageNewSceneTriggerf8bb2bcd59304e3aOnClickEvent>(_onTriggerf8bb2bcd59304e3aOnClick);
              // Run onLoad trigger on initial mount (matching React's useEffect on mount)
              this.add(RequestPageNewSceneTriggerf405b0decf004c33OnLoadEvent());
                }




                          FutureOr<void> _onTrigger1075ade4012044edOnClick(
                            RequestPageNewSceneTrigger1075ade4012044edOnClickEvent event,
                            Emitter<RequestPageNewSceneState> emit,
                              ) {
                                    di.get<AppRouter>().back();
 }
                          FutureOr<void> _onTrigger3d1f71856f384c7dOnClick(
                            RequestPageNewSceneTrigger3d1f71856f384c7dOnClickEvent event,
                            Emitter<RequestPageNewSceneState> emit,
                              ) {
                                      var l_selectedReqDataObject = di<AppBloc>().state.selectedReqDataObject;
        l_selectedReqDataObject = AppSelectedReqDataObject.fromJsonValue(di<AppBloc>().state.usersReqDetailsData);
        di<AppBloc>().add(AppSelectedReqDataObjectEvent(l_selectedReqDataObject));
      emitEffect(const UiEffect.bottomSheet(componentId: '01A1B052C55474539E3EBD4408B0B4D7'));
 }
                          FutureOr<void> _onTrigger75fdab1af12b4c58OnClick(
                            RequestPageNewSceneTrigger75fdab1af12b4c58OnClickEvent event,
                            Emitter<RequestPageNewSceneState> emit,
                              ) {
                                      var l_selectedReqDataObject = di<AppBloc>().state.selectedReqDataObject;
        l_selectedReqDataObject = AppSelectedReqDataObject.fromJsonValue(di<AppBloc>().state.usersReqDetailsData);
        di<AppBloc>().add(AppSelectedReqDataObjectEvent(l_selectedReqDataObject));
      emitEffect(const UiEffect.bottomSheet(componentId: '01A1AF7371687C22B27BBEA423CCF2CD'));
 }
                          FutureOr<void> _onTriggera78a7923a1574859OnClick(
                            RequestPageNewSceneTriggera78a7923a1574859OnClickEvent event,
                            Emitter<RequestPageNewSceneState> emit,
                              ) {
                                    if (((event.item?.kind).toString() == ('image').toString())) {
      emitEffect(UiEffect.dialog(componentId: '01A1D54583B17D33AB28B5AA5E8253C2', payload: {'link': di<AppBloc>().state.reqDetailsAttachments?.elementAtOrNull((event.itemIndex ?? 0))?.url?.toString() ?? '', 'imageFileName': event.item?['name']?.toString() ?? ''}));
      }
      else if (((event.item?.kind).toString() == ('video').toString())) {
      emitEffect(UiEffect.dialog(componentId: '01A1D5500E81715B96FB44D24CC3E296', payload: {'url': di<AppBloc>().state.reqDetailsAttachments?.elementAtOrNull((event.itemIndex ?? 0))?.url?.toString() ?? '', 'videoFileName': event.item?['name']?.toString() ?? ''}));
      }
      else {
      emitEffect(UiEffect.dialog(componentId: '01A1D55499907044AD097FF7CC740251', payload: {'url': di<AppBloc>().state.reqDetailsAttachments?.elementAtOrNull((event.itemIndex ?? 0))?.url?.toString() ?? '', 'audioFileName': event.item?['name']?.toString() ?? ''}));
      }
 }
                          FutureOr<void> _onTriggerd8375e38c0d54201OnClick(
                            RequestPageNewSceneTriggerd8375e38c0d54201OnClickEvent event,
                            Emitter<RequestPageNewSceneState> emit,
                              ) async {
                                      var l_toast = di<AppBloc>().state.toast;
  dynamic idCompletePostResult;
  dynamic idCompleteResult;
  dynamic idCancelResult;
  dynamic idCompleteResult2;
      if (((di<AppBloc>().state.loginData?.user?.role).toString() == ('staff').toString()) && ((di<AppBloc>().state.usersReqDetailsData?.status).toString() == ('pending').toString())) {
        idCompletePostResult = await IdCompletePostUseCase(repository: IdCompletePostRepositoryImpl()).call(
          {
          "note": "Sample note"
        },
          headers: {
              "Content-Type": "application/json",
              "Authorization": "Bearer ${di<AppBloc>().state.token}"
            },
          dynamicUrl: "${di<AppBloc>().state.baseUrl}/desk/requests/${di<AppBloc>().state.selectedReqDataObject?.id}/accept",
        );
      if (((double.tryParse(((idCompletePostResult?.statusCode ?? qJsonPath((idCompletePostResult.dataOrNull as dynamic), const <Object>['statusCode']))).toString()) ?? 0) >= 200)) {
      if (((qJsonPath((idCompletePostResult.dataOrNull as dynamic), const <Object>['data', 'status'])).toString() == ('success').toString())) {
        l_toast = (di<AppBloc>().state.toast).copyWith(
          msg: (qJsonPath((idCompletePostResult.dataOrNull as dynamic), const <Object>['data', 'msg']))?.toString() ?? '',
          status: (qJsonPath((idCompletePostResult.dataOrNull as dynamic), const <Object>['data', 'status']))?.toString() ?? '',
        );
        di<AppBloc>().add(AppToastEvent(l_toast));
      emitEffect(const UiEffect.toast(componentId: '01A187BA0501768FB4F22B7010E83351'));
      di.get<AppRouter>().back();
      }
      }
      }
      else if (((di<AppBloc>().state.loginData?.user?.role).toString() == ('user').toString()) && ((di<AppBloc>().state.usersReqDetailsData?.status).toString() == ('accepted').toString())) {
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
          dynamicUrl: "${di<AppBloc>().state.baseUrl}/${((di<AppBloc>().state.loginData?.user?.role).toString() == ('user').toString()) ? 'service' : ((di<AppBloc>().state.loginData?.user?.role).toString() == ('staff').toString()) ? 'desk' : di<AppBloc>().state.emptyString}/requests/${di<AppBloc>().state.reqDetailsClickedId}/complete",
        );
      if ((((idCompleteResult?.statusCode ?? qJsonPath((idCompleteResult.dataOrNull as dynamic), const <Object>['statusCode']))).toString() == (200).toString())) {
      if (((qJsonPath((idCompleteResult.dataOrNull as dynamic), const <Object>['data', 'status'])).toString() == ('success').toString())) {
        l_toast = ((di<AppBloc>().state.toast).copyWith(
          msg: (qJsonPath((idCompletePostResult.dataOrNull as dynamic), const <Object>['data', 'msg']))?.toString() ?? '',
          status: (qJsonPath((idCompletePostResult.dataOrNull as dynamic), const <Object>['data', 'status']))?.toString() ?? '',
        )).copyWith(
          msg: (qJsonPath((idCompleteResult.dataOrNull as dynamic), const <Object>['data', 'msg']))?.toString() ?? '',
          status: (qJsonPath((idCompleteResult.dataOrNull as dynamic), const <Object>['data', 'status']))?.toString() ?? '',
        );
        di<AppBloc>().add(AppToastEvent(l_toast));
      emitEffect(const UiEffect.toast(componentId: '01A187BA0501768FB4F22B7010E83351'));
      di.get<AppRouter>().back();
      }
      }
      }
      else if (((di<AppBloc>().state.loginData?.user?.role).toString() == ('user').toString()) && ((di<AppBloc>().state.usersReqDetailsData?.status).toString() == ('pending').toString())) {
        idCancelResult = await IdCancelUseCase(repository: IdCancelRepositoryImpl()).call(
          {},
          headers: {
              "Authorization": "Bearer ${di<AppBloc>().state.token}"
            },
          dynamicUrl: "${di<AppBloc>().state.baseUrl}/${((di<AppBloc>().state.loginData?.user?.role).toString() == ('user').toString()) ? 'service' : ((di<AppBloc>().state.loginData?.user?.role).toString() == ('staff').toString()) ? 'desk' : di<AppBloc>().state.emptyString}/requests/${di<AppBloc>().state.reqDetailsClickedId}/cancel",
        );
      if (((((idCancelResult?.statusCode ?? qJsonPath((idCancelResult.dataOrNull as dynamic), const <Object>['statusCode']))) ?? 0) >= 200)) {
      if (((qJsonPath((idCancelResult.dataOrNull as dynamic), const <Object>['data', 'status'])).toString() == ('success').toString())) {
        l_toast = (((di<AppBloc>().state.toast).copyWith(
          msg: (qJsonPath((idCompletePostResult.dataOrNull as dynamic), const <Object>['data', 'msg']))?.toString() ?? '',
          status: (qJsonPath((idCompletePostResult.dataOrNull as dynamic), const <Object>['data', 'status']))?.toString() ?? '',
        )).copyWith(
          msg: (qJsonPath((idCompleteResult.dataOrNull as dynamic), const <Object>['data', 'msg']))?.toString() ?? '',
          status: (qJsonPath((idCompleteResult.dataOrNull as dynamic), const <Object>['data', 'status']))?.toString() ?? '',
        )).copyWith(
          msg: (qJsonPath((idCancelResult.dataOrNull as dynamic), const <Object>['data', 'msg']))?.toString() ?? '',
          status: (qJsonPath((idCancelResult.dataOrNull as dynamic), const <Object>['data', 'status']))?.toString() ?? '',
        );
        di<AppBloc>().add(AppToastEvent(l_toast));
      emitEffect(const UiEffect.toast(componentId: '01A187BA0501768FB4F22B7010E83351'));
      di.get<AppRouter>().back();
      }
      }
      }
      else if (((di<AppBloc>().state.loginData?.user?.role).toString() == ('staff').toString()) && ((di<AppBloc>().state.usersReqDetailsData?.status).toString() == ('accepted').toString())) {
        idCompleteResult2 = await IdCompleteUseCase(repository: IdCompleteRepositoryImpl()).call(
          {},
          headers: {
              "Authorization": "Bearer ${di<AppBloc>().state.token}",
              "Cache-Control": "no-cache",
              "User-Agent": "KuickStudio/1.0",
              "Accept": "*/*",
              "Accept-Encoding": "gzip, deflate, br",
              "Connection": "keep-alive"
            },
          dynamicUrl: "${di<AppBloc>().state.baseUrl}/${((di<AppBloc>().state.loginData?.user?.role).toString() == ('user').toString()) ? 'service' : ((di<AppBloc>().state.loginData?.user?.role).toString() == ('staff').toString()) ? 'desk' : di<AppBloc>().state.emptyString}/requests/${di<AppBloc>().state.reqDetailsClickedId}/complete",
        );
      if (((((idCompleteResult2?.statusCode ?? qJsonPath((idCompleteResult2.dataOrNull as dynamic), const <Object>['statusCode']))) ?? 0) >= 200)) {
      if (((qJsonPath((idCompleteResult2.dataOrNull as dynamic), const <Object>['data', 'status'])).toString() == ('success').toString())) {
        l_toast = ((((di<AppBloc>().state.toast).copyWith(
          msg: (qJsonPath((idCompletePostResult.dataOrNull as dynamic), const <Object>['data', 'msg']))?.toString() ?? '',
          status: (qJsonPath((idCompletePostResult.dataOrNull as dynamic), const <Object>['data', 'status']))?.toString() ?? '',
        )).copyWith(
          msg: (qJsonPath((idCompleteResult.dataOrNull as dynamic), const <Object>['data', 'msg']))?.toString() ?? '',
          status: (qJsonPath((idCompleteResult.dataOrNull as dynamic), const <Object>['data', 'status']))?.toString() ?? '',
        )).copyWith(
          msg: (qJsonPath((idCancelResult.dataOrNull as dynamic), const <Object>['data', 'msg']))?.toString() ?? '',
          status: (qJsonPath((idCancelResult.dataOrNull as dynamic), const <Object>['data', 'status']))?.toString() ?? '',
        )).copyWith(
          msg: (qJsonPath((idCompleteResult2.dataOrNull as dynamic), const <Object>['data', 'msg']))?.toString() ?? '',
          status: (qJsonPath((idCompleteResult2.dataOrNull as dynamic), const <Object>['data', 'status']))?.toString() ?? '',
        );
        di<AppBloc>().add(AppToastEvent(l_toast));
      emitEffect(const UiEffect.toast(componentId: '01A187BA0501768FB4F22B7010E83351'));
      di.get<AppRouter>().back();
      }
      }
      }
      else {
      if (((di<AppBloc>().state.loginData?.user?.role).toString() == ('user').toString()) || ((di<AppBloc>().state.loginData?.user?.role).toString() == ('admin').toString())) {
      di.get<AppRouter>().toNamed('home-main', data: {"allowBackNavigation":true});
      }
      else {
      di.get<AppRouter>().toNamed('staff-home', data: {"allowBackNavigation":true});
      }
      }
 }
                          FutureOr<void> _onTriggerf166cd716518406bOnClick(
                            RequestPageNewSceneTriggerf166cd716518406bOnClickEvent event,
                            Emitter<RequestPageNewSceneState> emit,
                              ) {
                                      var l_selectedReqDataObject = di<AppBloc>().state.selectedReqDataObject;
        l_selectedReqDataObject = AppSelectedReqDataObject.fromJsonValue(di<AppBloc>().state.usersReqDetailsData);
        di<AppBloc>().add(AppSelectedReqDataObjectEvent(l_selectedReqDataObject));
      emitEffect(const UiEffect.bottomSheet(componentId: '01A1B067E3C67F2A931A1902E70C7EEF'));
 }
                          FutureOr<void> _onTriggerf405b0decf004c33OnLoad(
                            RequestPageNewSceneTriggerf405b0decf004c33OnLoadEvent event,
                            Emitter<RequestPageNewSceneState> emit,
                              ) {
                                    _executeF405b0decf004c33OnLoadParallel1(event, emit);
 }
                          FutureOr<void> _onTriggerf8bb2bcd59304e3aOnClick(
                            RequestPageNewSceneTriggerf8bb2bcd59304e3aOnClickEvent event,
                            Emitter<RequestPageNewSceneState> emit,
                              ) {
                                    if (((event.item?.kind).toString() == ('image').toString())) {
      emitEffect(UiEffect.dialog(componentId: '01A1D54583B17D33AB28B5AA5E8253C2', payload: {'link': di<AppBloc>().state.reqDetailsAttachments?.elementAtOrNull((event.itemIndex ?? 0))?.url?.toString() ?? '', 'imageFileName': event.item?['name']?.toString() ?? ''}));
      }
      else if (((event.item?.kind).toString() == ('video').toString())) {
      emitEffect(UiEffect.dialog(componentId: '01A1D5500E81715B96FB44D24CC3E296', payload: {'url': di<AppBloc>().state.reqDetailsAttachments?.elementAtOrNull((event.itemIndex ?? 0))?.url?.toString() ?? '', 'videoFileName': event.item?['name']?.toString() ?? ''}));
      }
      else {
      emitEffect(UiEffect.dialog(componentId: '01A1D55499907044AD097FF7CC740251', payload: {'url': di<AppBloc>().state.reqDetailsAttachments?.elementAtOrNull((event.itemIndex ?? 0))?.url?.toString() ?? '', 'audioFileName': event.item?['name']?.toString() ?? ''}));
      }
 }

                                Future<void> _executeF405b0decf004c33OnLoadParallel1(RequestPageNewSceneTriggerf405b0decf004c33OnLoadEvent event, Emitter<RequestPageNewSceneState> emit) async {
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
        dynamicUrl: "${di<AppBloc>().state.baseUrl}/${((di<AppBloc>().state.loginData?.user?.role).toString() == ('admin').toString()) ? 'service' : ((di<AppBloc>().state.loginData?.user?.role).toString() == ('user').toString()) ? 'service' : 'desk'}/requests/${di<AppBloc>().state.reqDetailsClickedId}/attachments",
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

