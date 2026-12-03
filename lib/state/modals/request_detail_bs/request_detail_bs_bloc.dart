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

part 'request_detail_bs_event.dart';
part 'request_detail_bs_state.dart';

class RequestDetailBSBloc extends Bloc<RequestDetailBSEvent,
  RequestDetailBSState>
  with ClosedBlocGuard<RequestDetailBSEvent, RequestDetailBSState>,
    QEffectEmitter<RequestDetailBSEvent, RequestDetailBSState> {

      RequestDetailBSBloc() : super(RequestDetailBSState.initial()) {
      
          on<RequestDetailBSCurrentSceneEvent>(_onCurrentScene);
            on<RequestDetailBSTrigger01A196A481E57D768EBBC9278A84E5FFOnLoadEvent>(_onTrigger01A196A481E57D768EBBC9278A84E5FFOnLoad);
            on<RequestDetailBSTrigger01A1DE037B2D706C83F946C4EC970C83OnClickEvent>(_onTrigger01A1DE037B2D706C83F946C4EC970C83OnClick);
              // Run onLoad trigger on initial mount (matching React's useEffect on mount)
              this.add(RequestDetailBSTrigger01A196A481E57D768EBBC9278A84E5FFOnLoadEvent());
                }



                      FutureOr<void> _onCurrentScene(
                        RequestDetailBSCurrentSceneEvent event,
                        Emitter<RequestDetailBSState> emit,
                          ) {
                          emit(state.copyWith(currentScene: event.value));
                          }

                          FutureOr<void> _onTrigger01A196A481E57D768EBBC9278A84E5FFOnLoad(
                            RequestDetailBSTrigger01A196A481E57D768EBBC9278A84E5FFOnLoadEvent event,
                            Emitter<RequestDetailBSState> emit,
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
                            RequestDetailBSTrigger01A1DE037B2D706C83F946C4EC970C83OnClickEvent event,
                            Emitter<RequestDetailBSState> emit,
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


                                  }

