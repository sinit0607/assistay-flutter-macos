import 'dart:async';
import 'package:flutter/material.dart' hide Icons;
import 'package:equatable/equatable.dart';
import 'package:kuick_studio_export_flutter/state/pages/all_request_page/models/all_request_page_req_data_list.dart';
import 'package:kuick_studio_export_flutter/state/pages/all_request_page/models/all_request_page_pending_req_list.dart';
import 'package:kuick_studio_export_flutter/state/pages/all_request_page/models/all_request_page_completed_req_list.dart';
import 'package:kuick_studio_export_flutter/state/pages/all_request_page/models/all_request_page_cancelled_req_list_data.dart';
import 'package:qlib/qlib.dart';
export 'package:kuick_studio_export_flutter/state/pages/all_request_page/models/all_request_page_req_data_list.dart';
export 'package:kuick_studio_export_flutter/state/pages/all_request_page/models/all_request_page_pending_req_list.dart';
export 'package:kuick_studio_export_flutter/state/pages/all_request_page/models/all_request_page_completed_req_list.dart';
export 'package:kuick_studio_export_flutter/state/pages/all_request_page/models/all_request_page_cancelled_req_list_data.dart';
import 'package:hydrated_bloc/hydrated_bloc.dart';
import 'package:kuick_studio_export_flutter/core/closed_bloc_guard.dart';


import 'package:kuick_studio_export_flutter/domain/usecases/service_requests_usecase.dart';
import 'package:kuick_studio_export_flutter/data/repositories/service_requests_repository_impl.dart';
import 'package:kuick_studio_export_flutter/core/api_result.dart';
import 'package:qlib/qlib.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:app_di/app_di.dart';
import 'package:kuick_studio_export_flutter/state/app/app_bloc.dart';
import 'package:kuick_studio_export_flutter/core/actions/app_reusable_actions.dart';

part 'all_request_page_event.dart';
part 'all_request_page_state.dart';

class AllRequestPageBloc extends HydratedBloc<AllRequestPageEvent,
  AllRequestPageState>
  with ClosedBlocGuard<AllRequestPageEvent, AllRequestPageState>,
    QEffectEmitter<AllRequestPageEvent, AllRequestPageState> {

      AllRequestPageBloc() : super(AllRequestPageState.initial()) {
      
          on<AllRequestPageCurrentSceneEvent>(_onCurrentScene);
          on<AllRequestPageReqDataListEvent>(_onReqDataList);
          on<AllRequestPagePendingReqListEvent>(_onPendingReqList);
          on<AllRequestPageCompletedReqListEvent>(_onCompletedReqList);
          on<AllRequestPageCancelledReqListDataEvent>(_onCancelledReqListData);
          on<AllRequestPageSelectedTabEvent>(_onSelectedTab);
          on<AllRequestPageAllReqListLoadingEvent>(_onAllReqListLoading);
            on<AllRequestPageTrigger01A19C755FD5747AB167377EE68B17C4OnLoadEvent>(_onTrigger01A19C755FD5747AB167377EE68B17C4OnLoad);
            on<AllRequestPageTrigger01A19C793515783C9BEB9DDCB32C8025OnLoadEvent>(_onTrigger01A19C793515783C9BEB9DDCB32C8025OnLoad);
            on<AllRequestPageTrigger01A19C81219A759980B39045C6705D5COnLoadEvent>(_onTrigger01A19C81219A759980B39045C6705D5COnLoad);
            on<AllRequestPageTrigger01A19C97F39B73919DE7C7205E0A88D7OnLoadEvent>(_onTrigger01A19C97F39B73919DE7C7205E0A88D7OnLoad);
            on<AllRequestPageTrigger01A19CA6050876D4876CEFCCFD2DD7E3OnLoadEvent>(_onTrigger01A19CA6050876D4876CEFCCFD2DD7E3OnLoad);
            on<AllRequestPageTrigger01A1CF3EF8587EA9969C7BF175FCDBBBOnLoadEvent>(_onTrigger01A1CF3EF8587EA9969C7BF175FCDBBBOnLoad);
            on<AllRequestPageTrigger01A1CFB48FEF787AA9F5A1BFA8746BF8OnClickEvent>(_onTrigger01A1CFB48FEF787AA9F5A1BFA8746BF8OnClick);
            on<AllRequestPageTrigger01A1E40D602D7D36AEF6AA8CD36DB6B2OnPullToRefreshEvent>(_onTrigger01A1E40D602D7D36AEF6AA8CD36DB6B2OnPullToRefresh);
            on<AllRequestPageTrigger01A1E85A417E750F9FFB7F5B2B3E2B54OnLoadEvent>(_onTrigger01A1E85A417E750F9FFB7F5B2B3E2B54OnLoad);
              // Run onLoad trigger on initial mount (matching React's useEffect on mount)
              this.add(AllRequestPageTrigger01A19C755FD5747AB167377EE68B17C4OnLoadEvent());
              // Run onLoad trigger on initial mount (matching React's useEffect on mount)
              this.add(AllRequestPageTrigger01A19C793515783C9BEB9DDCB32C8025OnLoadEvent());
              // Run onLoad trigger on initial mount (matching React's useEffect on mount)
              this.add(AllRequestPageTrigger01A19C81219A759980B39045C6705D5COnLoadEvent());
              // Run onLoad trigger on initial mount (matching React's useEffect on mount)
              this.add(AllRequestPageTrigger01A19C97F39B73919DE7C7205E0A88D7OnLoadEvent());
              // Run onLoad trigger on initial mount (matching React's useEffect on mount)
              this.add(AllRequestPageTrigger01A19CA6050876D4876CEFCCFD2DD7E3OnLoadEvent());
              // Run onLoad trigger on initial mount (matching React's useEffect on mount)
              this.add(AllRequestPageTrigger01A1CF3EF8587EA9969C7BF175FCDBBBOnLoadEvent());
              // Run onLoad trigger on initial mount (matching React's useEffect on mount)
              this.add(AllRequestPageTrigger01A1E85A417E750F9FFB7F5B2B3E2B54OnLoadEvent());
                }



                      FutureOr<void> _onCurrentScene(
                        AllRequestPageCurrentSceneEvent event,
                        Emitter<AllRequestPageState> emit,
                          ) {
                          emit(state.copyWith(currentScene: event.value));
                          }
                      FutureOr<void> _onReqDataList(
                        AllRequestPageReqDataListEvent event,
                        Emitter<AllRequestPageState> emit,
                          ) {
                          emit(state.copyWith(reqDataList: event.value));
                          }
                      FutureOr<void> _onPendingReqList(
                        AllRequestPagePendingReqListEvent event,
                        Emitter<AllRequestPageState> emit,
                          ) {
                          emit(state.copyWith(pendingReqList: event.value));
                          }
                      FutureOr<void> _onCompletedReqList(
                        AllRequestPageCompletedReqListEvent event,
                        Emitter<AllRequestPageState> emit,
                          ) {
                          emit(state.copyWith(completedReqList: event.value));
                          }
                      FutureOr<void> _onCancelledReqListData(
                        AllRequestPageCancelledReqListDataEvent event,
                        Emitter<AllRequestPageState> emit,
                          ) {
                          emit(state.copyWith(cancelledReqListData: event.value));
                          }
                      FutureOr<void> _onSelectedTab(
                        AllRequestPageSelectedTabEvent event,
                        Emitter<AllRequestPageState> emit,
                          ) {
                          emit(state.copyWith(selectedTab: event.value));
                          }
                      FutureOr<void> _onAllReqListLoading(
                        AllRequestPageAllReqListLoadingEvent event,
                        Emitter<AllRequestPageState> emit,
                          ) {
                          emit(state.copyWith(allReqListLoading: event.value));
                          }

                          FutureOr<void> _onTrigger01A19C755FD5747AB167377EE68B17C4OnLoad(
                            AllRequestPageTrigger01A19C755FD5747AB167377EE68B17C4OnLoadEvent event,
                            Emitter<AllRequestPageState> emit,
                              ) async {
                                dynamic serviceRequestsResult;
        serviceRequestsResult = await ServiceRequestsUseCase(repository: ServiceRequestsRepositoryImpl()).call(
          {},
          headers: {
              "Authorization": "Bearer {{token}}"
            },
          dynamicUrl: null,
        );
      if (serviceRequestsResult?.isSuccess == true) {
      } else {
      }
 }
                          FutureOr<void> _onTrigger01A19C793515783C9BEB9DDCB32C8025OnLoad(
                            AllRequestPageTrigger01A19C793515783C9BEB9DDCB32C8025OnLoadEvent event,
                            Emitter<AllRequestPageState> emit,
                              ) async {
                                      var l_pendingReqList = state.pendingReqList;
        var l_reqCountSammary = di<AppBloc>().state.reqCountSammary;
  dynamic serviceRequestsResult;
        serviceRequestsResult = await ServiceRequestsUseCase(repository: ServiceRequestsRepositoryImpl()).call(
          {
          "status": "pending",
          "page": 1,
          "per_page": 20
        },
          headers: {
              "Authorization": "Bearer ${di<AppBloc>().state.token}"
            },
          dynamicUrl: "${di<AppBloc>().state.baseUrl}/service/requests",
        );
      if ((((serviceRequestsResult?.statusCode ?? qJsonPath((serviceRequestsResult.dataOrNull as dynamic), const <Object>['statusCode']))).toString() == (200).toString())) {
      if (((qJsonPath((serviceRequestsResult.dataOrNull as dynamic), const <Object>['data', 'status'])).toString() == ('success').toString())) {
        l_pendingReqList = AllRequestPagePendingReqList.listFromJsonValue(qJsonPath((serviceRequestsResult.dataOrNull as dynamic), const <Object>['data', 'data']));
        emit(state.copyWith(pendingReqList: l_pendingReqList));
        l_reqCountSammary = (di<AppBloc>().state.reqCountSammary).copyWith(
          pending: (getInt((length(l_pendingReqList))?.toString()) ?? 0),
        );
        di<AppBloc>().add(AppReqCountSammaryEvent(l_reqCountSammary));
      }
      }
 }
                          FutureOr<void> _onTrigger01A19C81219A759980B39045C6705D5COnLoad(
                            AllRequestPageTrigger01A19C81219A759980B39045C6705D5COnLoadEvent event,
                            Emitter<AllRequestPageState> emit,
                              ) async {
                                      var l_reqDataList = state.reqDataList;
        var l_reqCountSammary = di<AppBloc>().state.reqCountSammary;
  dynamic serviceRequestsResult;
        serviceRequestsResult = await ServiceRequestsUseCase(repository: ServiceRequestsRepositoryImpl()).call(
          {
          "status": "accepted",
          "page": 1,
          "per_page": 20
        },
          headers: {
              "Authorization": "Bearer ${di<AppBloc>().state.token}"
            },
          dynamicUrl: "${di<AppBloc>().state.baseUrl}/service/requests",
        );
      if ((((serviceRequestsResult?.statusCode ?? qJsonPath((serviceRequestsResult.dataOrNull as dynamic), const <Object>['statusCode']))).toString() == (200).toString())) {
      if (((qJsonPath((serviceRequestsResult.dataOrNull as dynamic), const <Object>['data', 'status'])).toString() == ('success').toString())) {
        l_reqDataList = AllRequestPageReqDataList.listFromJsonValue(qJsonPath((serviceRequestsResult.dataOrNull as dynamic), const <Object>['data', 'data']));
        emit(state.copyWith(reqDataList: l_reqDataList));
        l_reqCountSammary = (di<AppBloc>().state.reqCountSammary).copyWith(
          accepted: (getInt((length(l_reqDataList))?.toString()) ?? 0),
        );
        di<AppBloc>().add(AppReqCountSammaryEvent(l_reqCountSammary));
      }
      }
 }
                          FutureOr<void> _onTrigger01A19C97F39B73919DE7C7205E0A88D7OnLoad(
                            AllRequestPageTrigger01A19C97F39B73919DE7C7205E0A88D7OnLoadEvent event,
                            Emitter<AllRequestPageState> emit,
                              ) async {
                                      var l_completedReqList = state.completedReqList;
        var l_reqCountSammary = di<AppBloc>().state.reqCountSammary;
  dynamic serviceRequestsResult;
        serviceRequestsResult = await ServiceRequestsUseCase(repository: ServiceRequestsRepositoryImpl()).call(
          {
          "status": "completed",
          "page": 1,
          "per_page": 20
        },
          headers: {
              "Authorization": "Bearer ${di<AppBloc>().state.token}"
            },
          dynamicUrl: "${di<AppBloc>().state.baseUrl}/service/requests",
        );
      if ((((serviceRequestsResult?.statusCode ?? qJsonPath((serviceRequestsResult.dataOrNull as dynamic), const <Object>['statusCode']))).toString() == (200).toString())) {
      if (((qJsonPath((serviceRequestsResult.dataOrNull as dynamic), const <Object>['data', 'status'])).toString() == ('success').toString())) {
        l_completedReqList = AllRequestPageCompletedReqList.listFromJsonValue(qJsonPath((serviceRequestsResult.dataOrNull as dynamic), const <Object>['data', 'data']));
        emit(state.copyWith(completedReqList: l_completedReqList));
        l_reqCountSammary = (di<AppBloc>().state.reqCountSammary).copyWith(
          completed: (getInt((length(l_completedReqList))?.toString()) ?? 0),
        );
        di<AppBloc>().add(AppReqCountSammaryEvent(l_reqCountSammary));
      }
      }
 }
                          FutureOr<void> _onTrigger01A19CA6050876D4876CEFCCFD2DD7E3OnLoad(
                            AllRequestPageTrigger01A19CA6050876D4876CEFCCFD2DD7E3OnLoadEvent event,
                            Emitter<AllRequestPageState> emit,
                              ) async {
                                      var l_cancelledReqListData = state.cancelledReqListData;
        var l_reqCountSammary = di<AppBloc>().state.reqCountSammary;
  dynamic serviceRequestsResult;
        serviceRequestsResult = await ServiceRequestsUseCase(repository: ServiceRequestsRepositoryImpl()).call(
          {
          "status": "cancelled",
          "page": 1,
          "per_page": 20
        },
          headers: {
              "Authorization": "Bearer ${di<AppBloc>().state.token}",
              "Cache-Control": "no-cache",
              "User-Agent": "KuickStudio/1.0",
              "Accept": "*/*",
              "Accept-Encoding": "gzip, deflate, br",
              "Connection": "keep-alive"
            },
          dynamicUrl: "${di<AppBloc>().state.baseUrl}/service/requests",
        );
      if ((((serviceRequestsResult?.statusCode ?? qJsonPath((serviceRequestsResult.dataOrNull as dynamic), const <Object>['statusCode']))).toString() == (200).toString())) {
      if (((qJsonPath((serviceRequestsResult.dataOrNull as dynamic), const <Object>['data', 'status'])).toString() == ('success').toString())) {
        l_cancelledReqListData = AllRequestPageCancelledReqListData.listFromJsonValue(qJsonPath((serviceRequestsResult.dataOrNull as dynamic), const <Object>['data', 'data']));
        emit(state.copyWith(cancelledReqListData: l_cancelledReqListData));
        l_reqCountSammary = (di<AppBloc>().state.reqCountSammary).copyWith(
          cancelled: (getInt((length(l_cancelledReqListData))?.toString()) ?? 0),
        );
        di<AppBloc>().add(AppReqCountSammaryEvent(l_reqCountSammary));
      }
      }
 }
                          FutureOr<void> _onTrigger01A1CF3EF8587EA9969C7BF175FCDBBBOnLoad(
                            AllRequestPageTrigger01A1CF3EF8587EA9969C7BF175FCDBBBOnLoadEvent event,
                            Emitter<AllRequestPageState> emit,
                              ) async {
                                      var l_allRequestData = di<AppBloc>().state.allRequestData;
        var l_reqCountSammary = di<AppBloc>().state.reqCountSammary;
  dynamic serviceRequestsResult;
        serviceRequestsResult = await ServiceRequestsUseCase(repository: ServiceRequestsRepositoryImpl()).call(
          {
          "status": di<AppBloc>().state.emptyString
        },
          headers: {
              "Authorization": "Bearer ${di<AppBloc>().state.token}",
              "Cache-Control": "no-cache",
              "User-Agent": "KuickStudio/1.0",
              "Accept": "*/*",
              "Accept-Encoding": "gzip, deflate, br",
              "Connection": "keep-alive"
            },
          dynamicUrl: "${di<AppBloc>().state.baseUrl}/service/requests",
        );
      if ((((serviceRequestsResult?.statusCode ?? qJsonPath((serviceRequestsResult.dataOrNull as dynamic), const <Object>['statusCode']))).toString() == (200).toString())) {
      if (((qJsonPath((serviceRequestsResult.dataOrNull as dynamic), const <Object>['data', 'status'])).toString() == ('success').toString())) {
        l_allRequestData = AppAllRequestData.listFromJsonValue(qJsonPath((serviceRequestsResult.dataOrNull as dynamic), const <Object>['data', 'data']));
        di<AppBloc>().add(AppAllRequestDataEvent(l_allRequestData));
        l_reqCountSammary = (di<AppBloc>().state.reqCountSammary).copyWith(
          all: (getInt((length(l_allRequestData))?.toString()) ?? 0),
        );
        di<AppBloc>().add(AppReqCountSammaryEvent(l_reqCountSammary));
      }
      }
 }
                          FutureOr<void> _onTrigger01A1CFB48FEF787AA9F5A1BFA8746BF8OnClick(
                            AllRequestPageTrigger01A1CFB48FEF787AA9F5A1BFA8746BF8OnClickEvent event,
                            Emitter<AllRequestPageState> emit,
                              ) {
                                    emitEffect(const UiEffect.dialog(componentId: '01A190D418AF7470B7D7FD249C844A35'));
 }
                          FutureOr<void> _onTrigger01A1E40D602D7D36AEF6AA8CD36DB6B2OnPullToRefresh(
                            AllRequestPageTrigger01A1E40D602D7D36AEF6AA8CD36DB6B2OnPullToRefreshEvent event,
                            Emitter<AllRequestPageState> emit,
                              ) {
                               }
                          FutureOr<void> _onTrigger01A1E85A417E750F9FFB7F5B2B3E2B54OnLoad(
                            AllRequestPageTrigger01A1E85A417E750F9FFB7F5B2B3E2B54OnLoadEvent event,
                            Emitter<AllRequestPageState> emit,
                              ) async {
                                      var l_selectedTab = state.selectedTab;
        var l_allRequestData = di<AppBloc>().state.allRequestData;
        l_selectedTab = (di<AppBloc>().state.emptyString.toString())?.toString() ?? '';
        emit(state.copyWith(selectedTab: l_selectedTab));
      final rUFRequestsResult = await AppReusableActions.rUFRequests(status: l_selectedTab?.toString() ?? '');
        l_allRequestData = AppAllRequestData.listFromJsonValue(qJsonPath(rUFRequestsResult, const <Object>['data', 'data']));
        di<AppBloc>().add(AppAllRequestDataEvent(l_allRequestData));
 }


                              @override
                              AllRequestPageState? fromJson(Map<String, dynamic> json) {
                                return AllRequestPageState.fromMap(json);
                                }

                                @override
                                Map<String, dynamic>? toJson(AllRequestPageState state) {
                                  return state.toMap();
                                  }
                                  }

