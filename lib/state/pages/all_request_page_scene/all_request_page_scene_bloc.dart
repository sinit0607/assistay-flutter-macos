import 'dart:async';
import 'package:flutter/material.dart' hide Icons;
import 'package:equatable/equatable.dart';
import 'package:qlib/qlib.dart';
import
'package:flutter_bloc/flutter_bloc.dart';
import 'package:kuick_studio_export_flutter/core/closed_bloc_guard.dart';


import 'package:kuick_studio_export_flutter/domain/usecases/service_requests_usecase.dart';
import 'package:kuick_studio_export_flutter/data/repositories/service_requests_repository_impl.dart';
import 'package:kuick_studio_export_flutter/core/api_result.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:app_router/app_router.dart';
import 'package:app_di/app_di.dart';
import 'package:kuick_studio_export_flutter/state/app/app_bloc.dart';
import 'package:qlib/qlib.dart';
import 'package:kuick_studio_export_flutter/core/actions/app_reusable_actions.dart';
import 'package:kuick_studio_export_flutter/state/pages/all_request_page/all_request_page_bloc.dart';

part 'all_request_page_scene_event.dart';
part 'all_request_page_scene_state.dart';

class AllRequestPageSceneBloc extends Bloc<AllRequestPageSceneEvent,
  AllRequestPageSceneState>
  with ClosedBlocGuard<AllRequestPageSceneEvent, AllRequestPageSceneState>,
    QEffectEmitter<AllRequestPageSceneEvent, AllRequestPageSceneState> {
    final AllRequestPageBloc pageBloc;

      AllRequestPageSceneBloc({
      
      required this.pageBloc,
      }) : super(AllRequestPageSceneState.initial()) {
      
          on<AllRequestPageSceneFormInputDataEvent>(_onFormInputData);
          on<AllRequestPageSceneFormMetaDataEvent>(_onFormMetaData);
          on<AllRequestPageSceneFormModelEvent>(_onFormModel);
          on<AllRequestPageSceneFormHeaderDataEvent>(_onFormHeaderData);
          on<AllRequestPageSceneFormInputData01A1A133C4587B11A9B78FD913A7F6EDEvent>(_onFormInputData01A1A133C4587B11A9B78FD913A7F6ED);
          on<AllRequestPageSceneFormHeaderData177af34a42caEvent>(_onFormHeaderData177af34a42ca);
          on<AllRequestPageSceneFormModel05e79583d980Event>(_onFormModel05e79583d980);
          on<AllRequestPageSceneFormMetaData4c01c381345bEvent>(_onFormMetaData4c01c381345b);
          on<AllRequestPageSceneFormMetaData2f0d4776709dEvent>(_onFormMetaData2f0d4776709d);
          on<AllRequestPageSceneFormHeaderDataB90247421c08Event>(_onFormHeaderDataB90247421c08);
          on<AllRequestPageSceneFormModel19dfb1e77888Event>(_onFormModel19dfb1e77888);
          on<AllRequestPageSceneFormInputData01A1A1346D537C9492DACAF3201FD2FCEvent>(_onFormInputData01A1A1346D537C9492DACAF3201FD2FC);
          on<AllRequestPageSceneFormInputData01A1A1358B3D7554B973ACEE11AADD67Event>(_onFormInputData01A1A1358B3D7554B973ACEE11AADD67);
          on<AllRequestPageSceneFormModel2e4f7eb4ffbdEvent>(_onFormModel2e4f7eb4ffbd);
          on<AllRequestPageSceneFormMetaData95ed6d43d502Event>(_onFormMetaData95ed6d43d502);
          on<AllRequestPageSceneFormHeaderDataAffe2d7d2730Event>(_onFormHeaderDataAffe2d7d2730);
          on<AllRequestPageSceneFormInputData01A1A136F2D470E6AB82B1C39C72DE98Event>(_onFormInputData01A1A136F2D470E6AB82B1C39C72DE98);
          on<AllRequestPageSceneFormModelB139155c6384Event>(_onFormModelB139155c6384);
          on<AllRequestPageSceneFormMetaDataF475f32f21a9Event>(_onFormMetaDataF475f32f21a9);
          on<AllRequestPageSceneFormHeaderDataE416ef1020a0Event>(_onFormHeaderDataE416ef1020a0);
          on<AllRequestPageSceneFormModelF5b299f6cf69Event>(_onFormModelF5b299f6cf69);
          on<AllRequestPageSceneFormInputData01A1BFA5232B72AB9FBE9872CA363809Event>(_onFormInputData01A1BFA5232B72AB9FBE9872CA363809);
          on<AllRequestPageSceneFormMetaDataB1520b34f8a8Event>(_onFormMetaDataB1520b34f8a8);
          on<AllRequestPageSceneFormHeaderDataDe5edf2c5c26Event>(_onFormHeaderDataDe5edf2c5c26);
          on<AllRequestPageSceneFormMetaDataDa68131f4c53Event>(_onFormMetaDataDa68131f4c53);
          on<AllRequestPageSceneFormInputData01A1CF4865677EB7969966874976AECEEvent>(_onFormInputData01A1CF4865677EB7969966874976AECE);
          on<AllRequestPageSceneFormModel77a638e6de0eEvent>(_onFormModel77a638e6de0e);
          on<AllRequestPageSceneFormHeaderData308fc0835e67Event>(_onFormHeaderData308fc0835e67);
            on<AllRequestPageSceneTrigger1d44c97cacf04d79OnClickEvent>(_onTrigger1d44c97cacf04d79OnClick);
            on<AllRequestPageSceneTrigger2eb300ddff4a4f60OnClickEvent>(_onTrigger2eb300ddff4a4f60OnClick);
            on<AllRequestPageSceneTrigger2fb6731918d34091OnChangeEvent>(_onTrigger2fb6731918d34091OnChange);
            on<AllRequestPageSceneTrigger325ffe4719b04e0dOnClickEvent>(_onTrigger325ffe4719b04e0dOnClick);
            on<AllRequestPageSceneTrigger3283ea180e6a4078OnChangeEvent>(_onTrigger3283ea180e6a4078OnChange);
            on<AllRequestPageSceneTrigger3cd359954c88466eOnPullToRefreshEvent>(_onTrigger3cd359954c88466eOnPullToRefresh);
            on<AllRequestPageSceneTrigger4bf8ba2248234f90FormSubmitEvent>(_onTrigger4bf8ba2248234f90FormSubmit);
            on<AllRequestPageSceneTrigger4d7508d91b2d4d5fOnChangeEvent>(_onTrigger4d7508d91b2d4d5fOnChange);
            on<AllRequestPageSceneTrigger4fb06be1b4074711OnChangeEvent>(_onTrigger4fb06be1b4074711OnChange);
            on<AllRequestPageSceneTrigger523d356214624907FormSubmitEvent>(_onTrigger523d356214624907FormSubmit);
            on<AllRequestPageSceneTrigger5a1bf59197294fb3OnClickEvent>(_onTrigger5a1bf59197294fb3OnClick);
            on<AllRequestPageSceneTrigger6ca169939f0e486dOnClickEvent>(_onTrigger6ca169939f0e486dOnClick);
            on<AllRequestPageSceneTrigger7fd2342f7a034753OnPullToRefreshEvent>(_onTrigger7fd2342f7a034753OnPullToRefresh);
            on<AllRequestPageSceneTrigger8941a51b6d4a42b4OnClickEvent>(_onTrigger8941a51b6d4a42b4OnClick);
            on<AllRequestPageSceneTrigger98a8bdeac9a64983OnClickEvent>(_onTrigger98a8bdeac9a64983OnClick);
            on<AllRequestPageSceneTrigger991561ec42af426cOnClickEvent>(_onTrigger991561ec42af426cOnClick);
            on<AllRequestPageSceneTriggeraaaf32112a5d4cd3OnClickEvent>(_onTriggeraaaf32112a5d4cd3OnClick);
            on<AllRequestPageSceneTriggerb0e54249af6f4855FormSubmitEvent>(_onTriggerb0e54249af6f4855FormSubmit);
            on<AllRequestPageSceneTriggerbe465c6330f94347OnPullToRefreshEvent>(_onTriggerbe465c6330f94347OnPullToRefresh);
            on<AllRequestPageSceneTriggerbed4d139628b4f23FormSubmitEvent>(_onTriggerbed4d139628b4f23FormSubmit);
            on<AllRequestPageSceneTriggerc2aa5126ec314a23OnClickEvent>(_onTriggerc2aa5126ec314a23OnClick);
            on<AllRequestPageSceneTriggercb65957cdf5f4e27OnPullToRefreshEvent>(_onTriggercb65957cdf5f4e27OnPullToRefresh);
            on<AllRequestPageSceneTriggercedc38d51d6d4593OnClickEvent>(_onTriggercedc38d51d6d4593OnClick);
            on<AllRequestPageSceneTriggerd68950a251fd4dbaOnLoadEvent>(_onTriggerd68950a251fd4dbaOnLoad);
            on<AllRequestPageSceneTriggerd87340d606f94fc8FormSubmitEvent>(_onTriggerd87340d606f94fc8FormSubmit);
            on<AllRequestPageSceneTriggerf3feca7a518944efOnPullToRefreshEvent>(_onTriggerf3feca7a518944efOnPullToRefresh);
            on<AllRequestPageSceneTriggerf6a1b035b3b64de8OnChangeEvent>(_onTriggerf6a1b035b3b64de8OnChange);
            on<AllRequestPageSceneTrigger01A19C755FD5747AB167377EE68B17C4OnLoadEvent>(_onTrigger01A19C755FD5747AB167377EE68B17C4OnLoad);
            on<AllRequestPageSceneTrigger01A19C793515783C9BEB9DDCB32C8025OnLoadEvent>(_onTrigger01A19C793515783C9BEB9DDCB32C8025OnLoad);
            on<AllRequestPageSceneTrigger01A19C81219A759980B39045C6705D5COnLoadEvent>(_onTrigger01A19C81219A759980B39045C6705D5COnLoad);
            on<AllRequestPageSceneTrigger01A19C97F39B73919DE7C7205E0A88D7OnLoadEvent>(_onTrigger01A19C97F39B73919DE7C7205E0A88D7OnLoad);
            on<AllRequestPageSceneTrigger01A19CA6050876D4876CEFCCFD2DD7E3OnLoadEvent>(_onTrigger01A19CA6050876D4876CEFCCFD2DD7E3OnLoad);
            on<AllRequestPageSceneTrigger01A1CF3EF8587EA9969C7BF175FCDBBBOnLoadEvent>(_onTrigger01A1CF3EF8587EA9969C7BF175FCDBBBOnLoad);
            on<AllRequestPageSceneTrigger01A1CFB48FEF787AA9F5A1BFA8746BF8OnClickEvent>(_onTrigger01A1CFB48FEF787AA9F5A1BFA8746BF8OnClick);
            on<AllRequestPageSceneTrigger01A1E40D602D7D36AEF6AA8CD36DB6B2OnPullToRefreshEvent>(_onTrigger01A1E40D602D7D36AEF6AA8CD36DB6B2OnPullToRefresh);
            on<AllRequestPageSceneTrigger01A1E85A417E750F9FFB7F5B2B3E2B54OnLoadEvent>(_onTrigger01A1E85A417E750F9FFB7F5B2B3E2B54OnLoad);
              // Run onLoad trigger on initial mount (matching React's useEffect on mount)
              this.add(AllRequestPageSceneTriggerd68950a251fd4dbaOnLoadEvent());
              // Run onLoad trigger on initial mount (matching React's useEffect on mount)
              this.add(AllRequestPageSceneTrigger01A19C755FD5747AB167377EE68B17C4OnLoadEvent());
              // Run onLoad trigger on initial mount (matching React's useEffect on mount)
              this.add(AllRequestPageSceneTrigger01A19C793515783C9BEB9DDCB32C8025OnLoadEvent());
              // Run onLoad trigger on initial mount (matching React's useEffect on mount)
              this.add(AllRequestPageSceneTrigger01A19C81219A759980B39045C6705D5COnLoadEvent());
              // Run onLoad trigger on initial mount (matching React's useEffect on mount)
              this.add(AllRequestPageSceneTrigger01A19C97F39B73919DE7C7205E0A88D7OnLoadEvent());
              // Run onLoad trigger on initial mount (matching React's useEffect on mount)
              this.add(AllRequestPageSceneTrigger01A19CA6050876D4876CEFCCFD2DD7E3OnLoadEvent());
              // Run onLoad trigger on initial mount (matching React's useEffect on mount)
              this.add(AllRequestPageSceneTrigger01A1CF3EF8587EA9969C7BF175FCDBBBOnLoadEvent());
              // Run onLoad trigger on initial mount (matching React's useEffect on mount)
              this.add(AllRequestPageSceneTrigger01A1E85A417E750F9FFB7F5B2B3E2B54OnLoadEvent());
                }



                      FutureOr<void> _onFormInputData(
                        AllRequestPageSceneFormInputDataEvent event,
                        Emitter<AllRequestPageSceneState> emit,
                          ) {
                          emit(state.copyWith(formInputData: event.value));
                          }
                      FutureOr<void> _onFormMetaData(
                        AllRequestPageSceneFormMetaDataEvent event,
                        Emitter<AllRequestPageSceneState> emit,
                          ) {
                          emit(state.copyWith(formMetaData: event.value));
                          }
                      FutureOr<void> _onFormModel(
                        AllRequestPageSceneFormModelEvent event,
                        Emitter<AllRequestPageSceneState> emit,
                          ) {
                          emit(state.copyWith(formModel: event.value));
                          }
                      FutureOr<void> _onFormHeaderData(
                        AllRequestPageSceneFormHeaderDataEvent event,
                        Emitter<AllRequestPageSceneState> emit,
                          ) {
                          emit(state.copyWith(formHeaderData: event.value));
                          }
                      FutureOr<void> _onFormInputData01A1A133C4587B11A9B78FD913A7F6ED(
                        AllRequestPageSceneFormInputData01A1A133C4587B11A9B78FD913A7F6EDEvent event,
                        Emitter<AllRequestPageSceneState> emit,
                          ) {
                          emit(state.copyWith(formInputData01A1A133C4587B11A9B78FD913A7F6ED: event.value));
                          }
                      FutureOr<void> _onFormHeaderData177af34a42ca(
                        AllRequestPageSceneFormHeaderData177af34a42caEvent event,
                        Emitter<AllRequestPageSceneState> emit,
                          ) {
                          emit(state.copyWith(formHeaderData177af34a42ca: event.value));
                          }
                      FutureOr<void> _onFormModel05e79583d980(
                        AllRequestPageSceneFormModel05e79583d980Event event,
                        Emitter<AllRequestPageSceneState> emit,
                          ) {
                          emit(state.copyWith(formModel05e79583d980: event.value));
                          }
                      FutureOr<void> _onFormMetaData4c01c381345b(
                        AllRequestPageSceneFormMetaData4c01c381345bEvent event,
                        Emitter<AllRequestPageSceneState> emit,
                          ) {
                          emit(state.copyWith(formMetaData4c01c381345b: event.value));
                          }
                      FutureOr<void> _onFormMetaData2f0d4776709d(
                        AllRequestPageSceneFormMetaData2f0d4776709dEvent event,
                        Emitter<AllRequestPageSceneState> emit,
                          ) {
                          emit(state.copyWith(formMetaData2f0d4776709d: event.value));
                          }
                      FutureOr<void> _onFormHeaderDataB90247421c08(
                        AllRequestPageSceneFormHeaderDataB90247421c08Event event,
                        Emitter<AllRequestPageSceneState> emit,
                          ) {
                          emit(state.copyWith(formHeaderDataB90247421c08: event.value));
                          }
                      FutureOr<void> _onFormModel19dfb1e77888(
                        AllRequestPageSceneFormModel19dfb1e77888Event event,
                        Emitter<AllRequestPageSceneState> emit,
                          ) {
                          emit(state.copyWith(formModel19dfb1e77888: event.value));
                          }
                      FutureOr<void> _onFormInputData01A1A1346D537C9492DACAF3201FD2FC(
                        AllRequestPageSceneFormInputData01A1A1346D537C9492DACAF3201FD2FCEvent event,
                        Emitter<AllRequestPageSceneState> emit,
                          ) {
                          emit(state.copyWith(formInputData01A1A1346D537C9492DACAF3201FD2FC: event.value));
                          }
                      FutureOr<void> _onFormInputData01A1A1358B3D7554B973ACEE11AADD67(
                        AllRequestPageSceneFormInputData01A1A1358B3D7554B973ACEE11AADD67Event event,
                        Emitter<AllRequestPageSceneState> emit,
                          ) {
                          emit(state.copyWith(formInputData01A1A1358B3D7554B973ACEE11AADD67: event.value));
                          }
                      FutureOr<void> _onFormModel2e4f7eb4ffbd(
                        AllRequestPageSceneFormModel2e4f7eb4ffbdEvent event,
                        Emitter<AllRequestPageSceneState> emit,
                          ) {
                          emit(state.copyWith(formModel2e4f7eb4ffbd: event.value));
                          }
                      FutureOr<void> _onFormMetaData95ed6d43d502(
                        AllRequestPageSceneFormMetaData95ed6d43d502Event event,
                        Emitter<AllRequestPageSceneState> emit,
                          ) {
                          emit(state.copyWith(formMetaData95ed6d43d502: event.value));
                          }
                      FutureOr<void> _onFormHeaderDataAffe2d7d2730(
                        AllRequestPageSceneFormHeaderDataAffe2d7d2730Event event,
                        Emitter<AllRequestPageSceneState> emit,
                          ) {
                          emit(state.copyWith(formHeaderDataAffe2d7d2730: event.value));
                          }
                      FutureOr<void> _onFormInputData01A1A136F2D470E6AB82B1C39C72DE98(
                        AllRequestPageSceneFormInputData01A1A136F2D470E6AB82B1C39C72DE98Event event,
                        Emitter<AllRequestPageSceneState> emit,
                          ) {
                          emit(state.copyWith(formInputData01A1A136F2D470E6AB82B1C39C72DE98: event.value));
                          }
                      FutureOr<void> _onFormModelB139155c6384(
                        AllRequestPageSceneFormModelB139155c6384Event event,
                        Emitter<AllRequestPageSceneState> emit,
                          ) {
                          emit(state.copyWith(formModelB139155c6384: event.value));
                          }
                      FutureOr<void> _onFormMetaDataF475f32f21a9(
                        AllRequestPageSceneFormMetaDataF475f32f21a9Event event,
                        Emitter<AllRequestPageSceneState> emit,
                          ) {
                          emit(state.copyWith(formMetaDataF475f32f21a9: event.value));
                          }
                      FutureOr<void> _onFormHeaderDataE416ef1020a0(
                        AllRequestPageSceneFormHeaderDataE416ef1020a0Event event,
                        Emitter<AllRequestPageSceneState> emit,
                          ) {
                          emit(state.copyWith(formHeaderDataE416ef1020a0: event.value));
                          }
                      FutureOr<void> _onFormModelF5b299f6cf69(
                        AllRequestPageSceneFormModelF5b299f6cf69Event event,
                        Emitter<AllRequestPageSceneState> emit,
                          ) {
                          emit(state.copyWith(formModelF5b299f6cf69: event.value));
                          }
                      FutureOr<void> _onFormInputData01A1BFA5232B72AB9FBE9872CA363809(
                        AllRequestPageSceneFormInputData01A1BFA5232B72AB9FBE9872CA363809Event event,
                        Emitter<AllRequestPageSceneState> emit,
                          ) {
                          emit(state.copyWith(formInputData01A1BFA5232B72AB9FBE9872CA363809: event.value));
                          }
                      FutureOr<void> _onFormMetaDataB1520b34f8a8(
                        AllRequestPageSceneFormMetaDataB1520b34f8a8Event event,
                        Emitter<AllRequestPageSceneState> emit,
                          ) {
                          emit(state.copyWith(formMetaDataB1520b34f8a8: event.value));
                          }
                      FutureOr<void> _onFormHeaderDataDe5edf2c5c26(
                        AllRequestPageSceneFormHeaderDataDe5edf2c5c26Event event,
                        Emitter<AllRequestPageSceneState> emit,
                          ) {
                          emit(state.copyWith(formHeaderDataDe5edf2c5c26: event.value));
                          }
                      FutureOr<void> _onFormMetaDataDa68131f4c53(
                        AllRequestPageSceneFormMetaDataDa68131f4c53Event event,
                        Emitter<AllRequestPageSceneState> emit,
                          ) {
                          emit(state.copyWith(formMetaDataDa68131f4c53: event.value));
                          }
                      FutureOr<void> _onFormInputData01A1CF4865677EB7969966874976AECE(
                        AllRequestPageSceneFormInputData01A1CF4865677EB7969966874976AECEEvent event,
                        Emitter<AllRequestPageSceneState> emit,
                          ) {
                          emit(state.copyWith(formInputData01A1CF4865677EB7969966874976AECE: event.value));
                          }
                      FutureOr<void> _onFormModel77a638e6de0e(
                        AllRequestPageSceneFormModel77a638e6de0eEvent event,
                        Emitter<AllRequestPageSceneState> emit,
                          ) {
                          emit(state.copyWith(formModel77a638e6de0e: event.value));
                          }
                      FutureOr<void> _onFormHeaderData308fc0835e67(
                        AllRequestPageSceneFormHeaderData308fc0835e67Event event,
                        Emitter<AllRequestPageSceneState> emit,
                          ) {
                          emit(state.copyWith(formHeaderData308fc0835e67: event.value));
                          }

                          FutureOr<void> _onTrigger1d44c97cacf04d79OnClick(
                            AllRequestPageSceneTrigger1d44c97cacf04d79OnClickEvent event,
                            Emitter<AllRequestPageSceneState> emit,
                              ) {
                                      var l_reqDetailsClickedId = di<AppBloc>().state.reqDetailsClickedId;
        l_reqDetailsClickedId = (event.item?.id)?.toString() ?? '';
        di<AppBloc>().add(AppReqDetailsClickedIdEvent(l_reqDetailsClickedId));
      di.get<AppRouter>().toNamed('request-page-new', data: {"allowBackNavigation":true});
 }
                          FutureOr<void> _onTrigger2eb300ddff4a4f60OnClick(
                            AllRequestPageSceneTrigger2eb300ddff4a4f60OnClickEvent event,
                            Emitter<AllRequestPageSceneState> emit,
                              ) {
                                      var l_reqDetailsClickedId = di<AppBloc>().state.reqDetailsClickedId;
        l_reqDetailsClickedId = (event.item?.id)?.toString() ?? '';
        di<AppBloc>().add(AppReqDetailsClickedIdEvent(l_reqDetailsClickedId));
      di.get<AppRouter>().toNamed('request-page-new', data: {"allowBackNavigation":true});
 }
                          FutureOr<void> _onTrigger2fb6731918d34091OnChange(
                            AllRequestPageSceneTrigger2fb6731918d34091OnChangeEvent event,
                            Emitter<AllRequestPageSceneState> emit,
                              ) async {
                                      var l_pendingReqList = pageBloc.state.pendingReqList;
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
        pageBloc.add(AllRequestPagePendingReqListEvent(l_pendingReqList));
      }
      }
 }
                          FutureOr<void> _onTrigger325ffe4719b04e0dOnClick(
                            AllRequestPageSceneTrigger325ffe4719b04e0dOnClickEvent event,
                            Emitter<AllRequestPageSceneState> emit,
                              ) {
                                    di.get<AppRouter>().back();
 }
                          FutureOr<void> _onTrigger3283ea180e6a4078OnChange(
                            AllRequestPageSceneTrigger3283ea180e6a4078OnChangeEvent event,
                            Emitter<AllRequestPageSceneState> emit,
                              ) async {
                                      var l_cancelledReqListData = pageBloc.state.cancelledReqListData;
  dynamic serviceRequestsResult;
        serviceRequestsResult = await ServiceRequestsUseCase(repository: ServiceRequestsRepositoryImpl()).call(
          {
          "status": "cancelled",
          "page": 1,
          "per_page": 20,
          "q": state.formInputData01A1BFA5232B72AB9FBE9872CA363809?['cancelled_search']
        },
          headers: {
              "Authorization": "Bearer ${di<AppBloc>().state.token}"
            },
          dynamicUrl: "${di<AppBloc>().state.baseUrl}/service/requests",
        );
      if ((((serviceRequestsResult?.statusCode ?? qJsonPath((serviceRequestsResult.dataOrNull as dynamic), const <Object>['statusCode']))).toString() == (200).toString())) {
      if (((qJsonPath((serviceRequestsResult.dataOrNull as dynamic), const <Object>['data', 'status'])).toString() == ('success').toString())) {
        l_cancelledReqListData = AllRequestPageCancelledReqListData.listFromJsonValue(qJsonPath((serviceRequestsResult.dataOrNull as dynamic), const <Object>['data', 'data']));
        pageBloc.add(AllRequestPageCancelledReqListDataEvent(l_cancelledReqListData));
      }
      }
 }
                          FutureOr<void> _onTrigger3cd359954c88466eOnPullToRefresh(
                            AllRequestPageSceneTrigger3cd359954c88466eOnPullToRefreshEvent event,
                            Emitter<AllRequestPageSceneState> emit,
                              ) async {
                                    final rUFRequestsResult = await AppReusableActions.rUFRequests(status: pageBloc.state.selectedTab?.toString() ?? '');
 }
                          FutureOr<void> _onTrigger4bf8ba2248234f90FormSubmit(
                            AllRequestPageSceneTrigger4bf8ba2248234f90FormSubmitEvent event,
                            Emitter<AllRequestPageSceneState> emit,
                              ) {
                               }
                          FutureOr<void> _onTrigger4d7508d91b2d4d5fOnChange(
                            AllRequestPageSceneTrigger4d7508d91b2d4d5fOnChangeEvent event,
                            Emitter<AllRequestPageSceneState> emit,
                              ) async {
                                      var l_allRequestData = di<AppBloc>().state.allRequestData;
  dynamic serviceRequestsResult;
        serviceRequestsResult = await ServiceRequestsUseCase(repository: ServiceRequestsRepositoryImpl()).call(
          {
          "status": "pending",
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
        l_allRequestData = AppAllRequestData.listFromJsonValue(qJsonPath((serviceRequestsResult.dataOrNull as dynamic), const <Object>['data', 'data']));
        di<AppBloc>().add(AppAllRequestDataEvent(l_allRequestData));
      }
      }
 }
                          FutureOr<void> _onTrigger4fb06be1b4074711OnChange(
                            AllRequestPageSceneTrigger4fb06be1b4074711OnChangeEvent event,
                            Emitter<AllRequestPageSceneState> emit,
                              ) async {
                                      var l_completedReqList = pageBloc.state.completedReqList;
  dynamic serviceRequestsResult;
        serviceRequestsResult = await ServiceRequestsUseCase(repository: ServiceRequestsRepositoryImpl()).call(
          {
          "status": "completed",
          "page": 1,
          "per_page": 20,
          "q": state.formInputData01A1A136F2D470E6AB82B1C39C72DE98?['completed_search_feild']
        },
          headers: {
              "Authorization": "Bearer ${di<AppBloc>().state.token}"
            },
          dynamicUrl: "${di<AppBloc>().state.baseUrl}/service/requests",
        );
      if ((((serviceRequestsResult?.statusCode ?? qJsonPath((serviceRequestsResult.dataOrNull as dynamic), const <Object>['statusCode']))).toString() == (200).toString())) {
      if (((qJsonPath((serviceRequestsResult.dataOrNull as dynamic), const <Object>['data', 'status'])).toString() == ('success').toString())) {
        l_completedReqList = AllRequestPageCompletedReqList.listFromJsonValue(qJsonPath((serviceRequestsResult.dataOrNull as dynamic), const <Object>['data', 'data']));
        pageBloc.add(AllRequestPageCompletedReqListEvent(l_completedReqList));
      }
      }
 }
                          FutureOr<void> _onTrigger523d356214624907FormSubmit(
                            AllRequestPageSceneTrigger523d356214624907FormSubmitEvent event,
                            Emitter<AllRequestPageSceneState> emit,
                              ) {
                               }
                          FutureOr<void> _onTrigger5a1bf59197294fb3OnClick(
                            AllRequestPageSceneTrigger5a1bf59197294fb3OnClickEvent event,
                            Emitter<AllRequestPageSceneState> emit,
                              ) {
                                      var l_reqDetailsClickedId = di<AppBloc>().state.reqDetailsClickedId;
        l_reqDetailsClickedId = (event.item?.id)?.toString() ?? '';
        di<AppBloc>().add(AppReqDetailsClickedIdEvent(l_reqDetailsClickedId));
      di.get<AppRouter>().toNamed('request-page-new', data: {"allowBackNavigation":true});
 }
                          FutureOr<void> _onTrigger6ca169939f0e486dOnClick(
                            AllRequestPageSceneTrigger6ca169939f0e486dOnClickEvent event,
                            Emitter<AllRequestPageSceneState> emit,
                              ) async {
                                      var l_selectedTab = pageBloc.state.selectedTab;
        var l_completedReqList = pageBloc.state.completedReqList;
        l_selectedTab = "completed";
        pageBloc.add(AllRequestPageSelectedTabEvent(l_selectedTab));
      final rUFRequestsResult = await AppReusableActions.rUFRequests(status: l_selectedTab?.toString() ?? '');
        l_completedReqList = AllRequestPageCompletedReqList.listFromJsonValue(qJsonPath(rUFRequestsResult, const <Object>['data', 'data']));
        pageBloc.add(AllRequestPageCompletedReqListEvent(l_completedReqList));
 }
                          FutureOr<void> _onTrigger7fd2342f7a034753OnPullToRefresh(
                            AllRequestPageSceneTrigger7fd2342f7a034753OnPullToRefreshEvent event,
                            Emitter<AllRequestPageSceneState> emit,
                              ) async {
                                    final rUFRequestsResult = await AppReusableActions.rUFRequests(status: pageBloc.state.selectedTab?.toString() ?? '');
 }
                          FutureOr<void> _onTrigger8941a51b6d4a42b4OnClick(
                            AllRequestPageSceneTrigger8941a51b6d4a42b4OnClickEvent event,
                            Emitter<AllRequestPageSceneState> emit,
                              ) {
                                      var l_reqDetailsClickedId = di<AppBloc>().state.reqDetailsClickedId;
        l_reqDetailsClickedId = (event.item?.id)?.toString() ?? '';
        di<AppBloc>().add(AppReqDetailsClickedIdEvent(l_reqDetailsClickedId));
      di.get<AppRouter>().toNamed('request-page-new', data: {"allowBackNavigation":true});
 }
                          FutureOr<void> _onTrigger98a8bdeac9a64983OnClick(
                            AllRequestPageSceneTrigger98a8bdeac9a64983OnClickEvent event,
                            Emitter<AllRequestPageSceneState> emit,
                              ) async {
                                      var l_selectedTab = pageBloc.state.selectedTab;
        var l_pendingReqList = pageBloc.state.pendingReqList;
        l_selectedTab = "pending";
        pageBloc.add(AllRequestPageSelectedTabEvent(l_selectedTab));
      final rUFRequestsResult = await AppReusableActions.rUFRequests(status: l_selectedTab?.toString() ?? '');
        l_pendingReqList = AllRequestPagePendingReqList.listFromJsonValue(qJsonPath(rUFRequestsResult, const <Object>['data', 'data']));
        pageBloc.add(AllRequestPagePendingReqListEvent(l_pendingReqList));
 }
                          FutureOr<void> _onTrigger991561ec42af426cOnClick(
                            AllRequestPageSceneTrigger991561ec42af426cOnClickEvent event,
                            Emitter<AllRequestPageSceneState> emit,
                              ) async {
                                      var l_selectedTab = pageBloc.state.selectedTab;
        var l_allRequestData = di<AppBloc>().state.allRequestData;
        l_selectedTab = (di<AppBloc>().state.emptyString.toString())?.toString() ?? '';
        pageBloc.add(AllRequestPageSelectedTabEvent(l_selectedTab));
      final rUFRequestsResult = await AppReusableActions.rUFRequests(status: l_selectedTab?.toString() ?? '');
        l_allRequestData = AppAllRequestData.listFromJsonValue(qJsonPath(rUFRequestsResult, const <Object>['data', 'data']));
        di<AppBloc>().add(AppAllRequestDataEvent(l_allRequestData));
 }
                          FutureOr<void> _onTriggeraaaf32112a5d4cd3OnClick(
                            AllRequestPageSceneTriggeraaaf32112a5d4cd3OnClickEvent event,
                            Emitter<AllRequestPageSceneState> emit,
                              ) async {
                                      var l_selectedTab = pageBloc.state.selectedTab;
        var l_reqDataList = pageBloc.state.reqDataList;
        l_selectedTab = "accepted";
        pageBloc.add(AllRequestPageSelectedTabEvent(l_selectedTab));
      final rUFRequestsResult = await AppReusableActions.rUFRequests(status: l_selectedTab?.toString() ?? '');
        l_reqDataList = AllRequestPageReqDataList.listFromJsonValue(qJsonPath(rUFRequestsResult, const <Object>['data', 'data']));
        pageBloc.add(AllRequestPageReqDataListEvent(l_reqDataList));
 }
                          FutureOr<void> _onTriggerb0e54249af6f4855FormSubmit(
                            AllRequestPageSceneTriggerb0e54249af6f4855FormSubmitEvent event,
                            Emitter<AllRequestPageSceneState> emit,
                              ) {
                               }
                          FutureOr<void> _onTriggerbe465c6330f94347OnPullToRefresh(
                            AllRequestPageSceneTriggerbe465c6330f94347OnPullToRefreshEvent event,
                            Emitter<AllRequestPageSceneState> emit,
                              ) async {
                                    final rUFRequestsResult = await AppReusableActions.rUFRequests(status: pageBloc.state.selectedTab?.toString() ?? '');
 }
                          FutureOr<void> _onTriggerbed4d139628b4f23FormSubmit(
                            AllRequestPageSceneTriggerbed4d139628b4f23FormSubmitEvent event,
                            Emitter<AllRequestPageSceneState> emit,
                              ) {
                               }
                          FutureOr<void> _onTriggerc2aa5126ec314a23OnClick(
                            AllRequestPageSceneTriggerc2aa5126ec314a23OnClickEvent event,
                            Emitter<AllRequestPageSceneState> emit,
                              ) async {
                                      var l_selectedTab = pageBloc.state.selectedTab;
        var l_cancelledReqListData = pageBloc.state.cancelledReqListData;
        l_selectedTab = "cancelled";
        pageBloc.add(AllRequestPageSelectedTabEvent(l_selectedTab));
      final rUFRequestsResult = await AppReusableActions.rUFRequests(status: l_selectedTab?.toString() ?? '');
        l_cancelledReqListData = AllRequestPageCancelledReqListData.listFromJsonValue(qJsonPath(rUFRequestsResult, const <Object>['data', 'data']));
        pageBloc.add(AllRequestPageCancelledReqListDataEvent(l_cancelledReqListData));
 }
                          FutureOr<void> _onTriggercb65957cdf5f4e27OnPullToRefresh(
                            AllRequestPageSceneTriggercb65957cdf5f4e27OnPullToRefreshEvent event,
                            Emitter<AllRequestPageSceneState> emit,
                              ) async {
                                    final rUFRequestsResult = await AppReusableActions.rUFRequests(status: pageBloc.state.selectedTab?.toString() ?? '');
 }
                          FutureOr<void> _onTriggercedc38d51d6d4593OnClick(
                            AllRequestPageSceneTriggercedc38d51d6d4593OnClickEvent event,
                            Emitter<AllRequestPageSceneState> emit,
                              ) {
                                      var l_reqDetailsClickedId = di<AppBloc>().state.reqDetailsClickedId;
        l_reqDetailsClickedId = (event.item?.id)?.toString() ?? '';
        di<AppBloc>().add(AppReqDetailsClickedIdEvent(l_reqDetailsClickedId));
      di.get<AppRouter>().toNamed('request-page-new', data: {"allowBackNavigation":true});
 }
                          FutureOr<void> _onTriggerd68950a251fd4dbaOnLoad(
                            AllRequestPageSceneTriggerd68950a251fd4dbaOnLoadEvent event,
                            Emitter<AllRequestPageSceneState> emit,
                              ) {
                                      var l_allReqListLoading = pageBloc.state.allReqListLoading;
        var l_selectedTab = pageBloc.state.selectedTab;
        l_allReqListLoading = "true";
        pageBloc.add(AllRequestPageAllReqListLoadingEvent(l_allReqListLoading));
        l_selectedTab = (di<AppBloc>().state.emptyString.toString())?.toString() ?? '';
        pageBloc.add(AllRequestPageSelectedTabEvent(l_selectedTab));
      _executeD68950a251fd4dbaOnLoadParallel1(event, emit);
 }
                          FutureOr<void> _onTriggerd87340d606f94fc8FormSubmit(
                            AllRequestPageSceneTriggerd87340d606f94fc8FormSubmitEvent event,
                            Emitter<AllRequestPageSceneState> emit,
                              ) {
                               }
                          FutureOr<void> _onTriggerf3feca7a518944efOnPullToRefresh(
                            AllRequestPageSceneTriggerf3feca7a518944efOnPullToRefreshEvent event,
                            Emitter<AllRequestPageSceneState> emit,
                              ) async {
                                    final rUFRequestsResult = await AppReusableActions.rUFRequests(status: pageBloc.state.selectedTab?.toString() ?? '');
 }
                          FutureOr<void> _onTriggerf6a1b035b3b64de8OnChange(
                            AllRequestPageSceneTriggerf6a1b035b3b64de8OnChangeEvent event,
                            Emitter<AllRequestPageSceneState> emit,
                              ) async {
                                      var l_reqDataList = pageBloc.state.reqDataList;
  dynamic serviceRequestsResult;
        serviceRequestsResult = await ServiceRequestsUseCase(repository: ServiceRequestsRepositoryImpl()).call(
          {
          "status": "accepted",
          "page": 1,
          "per_page": 20,
          "q": state.formInputData01A1A1358B3D7554B973ACEE11AADD67?['accepted_input_fild']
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
        l_reqDataList = AllRequestPageReqDataList.listFromJsonValue(qJsonPath((serviceRequestsResult.dataOrNull as dynamic), const <Object>['data', 'data']));
        pageBloc.add(AllRequestPageReqDataListEvent(l_reqDataList));
      }
      }
 }
                          FutureOr<void> _onTrigger01A19C755FD5747AB167377EE68B17C4OnLoad(
                            AllRequestPageSceneTrigger01A19C755FD5747AB167377EE68B17C4OnLoadEvent event,
                            Emitter<AllRequestPageSceneState> emit,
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
                            AllRequestPageSceneTrigger01A19C793515783C9BEB9DDCB32C8025OnLoadEvent event,
                            Emitter<AllRequestPageSceneState> emit,
                              ) async {
                                      var l_pendingReqList = pageBloc.state.pendingReqList;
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
        pageBloc.add(AllRequestPagePendingReqListEvent(l_pendingReqList));
        l_reqCountSammary = (di<AppBloc>().state.reqCountSammary).copyWith(
          pending: (getInt((length(l_pendingReqList))?.toString()) ?? 0),
        );
        di<AppBloc>().add(AppReqCountSammaryEvent(l_reqCountSammary));
      }
      }
 }
                          FutureOr<void> _onTrigger01A19C81219A759980B39045C6705D5COnLoad(
                            AllRequestPageSceneTrigger01A19C81219A759980B39045C6705D5COnLoadEvent event,
                            Emitter<AllRequestPageSceneState> emit,
                              ) async {
                                      var l_reqDataList = pageBloc.state.reqDataList;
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
        pageBloc.add(AllRequestPageReqDataListEvent(l_reqDataList));
        l_reqCountSammary = (di<AppBloc>().state.reqCountSammary).copyWith(
          accepted: (getInt((length(l_reqDataList))?.toString()) ?? 0),
        );
        di<AppBloc>().add(AppReqCountSammaryEvent(l_reqCountSammary));
      }
      }
 }
                          FutureOr<void> _onTrigger01A19C97F39B73919DE7C7205E0A88D7OnLoad(
                            AllRequestPageSceneTrigger01A19C97F39B73919DE7C7205E0A88D7OnLoadEvent event,
                            Emitter<AllRequestPageSceneState> emit,
                              ) async {
                                      var l_completedReqList = pageBloc.state.completedReqList;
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
        pageBloc.add(AllRequestPageCompletedReqListEvent(l_completedReqList));
        l_reqCountSammary = (di<AppBloc>().state.reqCountSammary).copyWith(
          completed: (getInt((length(l_completedReqList))?.toString()) ?? 0),
        );
        di<AppBloc>().add(AppReqCountSammaryEvent(l_reqCountSammary));
      }
      }
 }
                          FutureOr<void> _onTrigger01A19CA6050876D4876CEFCCFD2DD7E3OnLoad(
                            AllRequestPageSceneTrigger01A19CA6050876D4876CEFCCFD2DD7E3OnLoadEvent event,
                            Emitter<AllRequestPageSceneState> emit,
                              ) async {
                                      var l_cancelledReqListData = pageBloc.state.cancelledReqListData;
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
        pageBloc.add(AllRequestPageCancelledReqListDataEvent(l_cancelledReqListData));
        l_reqCountSammary = (di<AppBloc>().state.reqCountSammary).copyWith(
          cancelled: (getInt((length(l_cancelledReqListData))?.toString()) ?? 0),
        );
        di<AppBloc>().add(AppReqCountSammaryEvent(l_reqCountSammary));
      }
      }
 }
                          FutureOr<void> _onTrigger01A1CF3EF8587EA9969C7BF175FCDBBBOnLoad(
                            AllRequestPageSceneTrigger01A1CF3EF8587EA9969C7BF175FCDBBBOnLoadEvent event,
                            Emitter<AllRequestPageSceneState> emit,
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
                            AllRequestPageSceneTrigger01A1CFB48FEF787AA9F5A1BFA8746BF8OnClickEvent event,
                            Emitter<AllRequestPageSceneState> emit,
                              ) {
                                    emitEffect(const UiEffect.dialog(componentId: '01A190D418AF7470B7D7FD249C844A35'));
 }
                          FutureOr<void> _onTrigger01A1E40D602D7D36AEF6AA8CD36DB6B2OnPullToRefresh(
                            AllRequestPageSceneTrigger01A1E40D602D7D36AEF6AA8CD36DB6B2OnPullToRefreshEvent event,
                            Emitter<AllRequestPageSceneState> emit,
                              ) {
                               }
                          FutureOr<void> _onTrigger01A1E85A417E750F9FFB7F5B2B3E2B54OnLoad(
                            AllRequestPageSceneTrigger01A1E85A417E750F9FFB7F5B2B3E2B54OnLoadEvent event,
                            Emitter<AllRequestPageSceneState> emit,
                              ) async {
                                      var l_selectedTab = pageBloc.state.selectedTab;
        var l_allRequestData = di<AppBloc>().state.allRequestData;
        l_selectedTab = (di<AppBloc>().state.emptyString.toString())?.toString() ?? '';
        pageBloc.add(AllRequestPageSelectedTabEvent(l_selectedTab));
      final rUFRequestsResult = await AppReusableActions.rUFRequests(status: l_selectedTab?.toString() ?? '');
        l_allRequestData = AppAllRequestData.listFromJsonValue(qJsonPath(rUFRequestsResult, const <Object>['data', 'data']));
        di<AppBloc>().add(AppAllRequestDataEvent(l_allRequestData));
 }

                                Future<void> _executeD68950a251fd4dbaOnLoadParallel1(AllRequestPageSceneTriggerd68950a251fd4dbaOnLoadEvent event, Emitter<AllRequestPageSceneState> emit) async {
        var l_allRequestData = di<AppBloc>().state.allRequestData;
        var l_reqCountSammary = di<AppBloc>().state.reqCountSammary;
        var l_allReqListLoading = pageBloc.state.allReqListLoading;
      Future(() async {
        final rUFRequestsResult = await AppReusableActions.rUFRequests(status: pageBloc.state.selectedTab?.toString() ?? '');
        l_allRequestData = AppAllRequestData.listFromJsonValue(qJsonPath(rUFRequestsResult['data'], const <Object>['data']));
        di<AppBloc>().add(AppAllRequestDataEvent(l_allRequestData));
        l_reqCountSammary = (di<AppBloc>().state.reqCountSammary).copyWith(
        all: (getInt((length(qJsonPath(rUFRequestsResult['data'], const <Object>['data'])))?.toString()) ?? 0),
        );
        di<AppBloc>().add(AppReqCountSammaryEvent(l_reqCountSammary));
        l_allReqListLoading = "false";
        pageBloc.add(AllRequestPageAllReqListLoadingEvent(l_allReqListLoading));
      });
      Future(() async {
        final rUFRequestsResult = await AppReusableActions.rUFRequests(status: "pending");
        l_reqCountSammary = ((di<AppBloc>().state.reqCountSammary).copyWith(
        all: (getInt((length(qJsonPath(rUFRequestsResult['data'], const <Object>['data'])))?.toString()) ?? 0),
        )).copyWith(
        pending: (getInt((length(qJsonPath(rUFRequestsResult['data'], const <Object>['data'])))?.toString()) ?? 0),
        );
        di<AppBloc>().add(AppReqCountSammaryEvent(l_reqCountSammary));
      });
      Future(() async {
        final rUFRequestsResult = await AppReusableActions.rUFRequests(status: "accepted");
        l_reqCountSammary = (((di<AppBloc>().state.reqCountSammary).copyWith(
        all: (getInt((length(qJsonPath(rUFRequestsResult['data'], const <Object>['data'])))?.toString()) ?? 0),
        )).copyWith(
        pending: (getInt((length(qJsonPath(rUFRequestsResult['data'], const <Object>['data'])))?.toString()) ?? 0),
        )).copyWith(
        accepted: (getInt((length(qJsonPath(rUFRequestsResult['data'], const <Object>['data'])))?.toString()) ?? 0),
        );
        di<AppBloc>().add(AppReqCountSammaryEvent(l_reqCountSammary));
      });
      Future(() async {
        final rUFRequestsResult = await AppReusableActions.rUFRequests(status: "completed");
        l_reqCountSammary = ((((di<AppBloc>().state.reqCountSammary).copyWith(
        all: (getInt((length(qJsonPath(rUFRequestsResult['data'], const <Object>['data'])))?.toString()) ?? 0),
        )).copyWith(
        pending: (getInt((length(qJsonPath(rUFRequestsResult['data'], const <Object>['data'])))?.toString()) ?? 0),
        )).copyWith(
        accepted: (getInt((length(qJsonPath(rUFRequestsResult['data'], const <Object>['data'])))?.toString()) ?? 0),
        )).copyWith(
        completed: (getInt((length(qJsonPath(rUFRequestsResult['data'], const <Object>['data'])))?.toString()) ?? 0),
        );
        di<AppBloc>().add(AppReqCountSammaryEvent(l_reqCountSammary));
      });
      Future(() async {
        final rUFRequestsResult = await AppReusableActions.rUFRequests(status: "cancelled");
        l_reqCountSammary = (((((di<AppBloc>().state.reqCountSammary).copyWith(
        all: (getInt((length(qJsonPath(rUFRequestsResult['data'], const <Object>['data'])))?.toString()) ?? 0),
        )).copyWith(
        pending: (getInt((length(qJsonPath(rUFRequestsResult['data'], const <Object>['data'])))?.toString()) ?? 0),
        )).copyWith(
        accepted: (getInt((length(qJsonPath(rUFRequestsResult['data'], const <Object>['data'])))?.toString()) ?? 0),
        )).copyWith(
        completed: (getInt((length(qJsonPath(rUFRequestsResult['data'], const <Object>['data'])))?.toString()) ?? 0),
        )).copyWith(
        cancelled: (getInt((length(qJsonPath(rUFRequestsResult['data'], const <Object>['data'])))?.toString()) ?? 0),
        );
        di<AppBloc>().add(AppReqCountSammaryEvent(l_reqCountSammary));
      });
  }

                                  }

