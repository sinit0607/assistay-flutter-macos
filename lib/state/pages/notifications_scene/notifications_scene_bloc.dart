import 'dart:async';
import 'package:flutter/material.dart' hide Icons;
import 'package:equatable/equatable.dart';
import 'package:qlib/qlib.dart';
import
'package:flutter_bloc/flutter_bloc.dart';
import 'package:kuick_studio_export_flutter/core/closed_bloc_guard.dart';


import 'package:kuick_studio_export_flutter/domain/usecases/me_notifications_usecase.dart';
import 'package:kuick_studio_export_flutter/data/repositories/me_notifications_repository_impl.dart';
import 'package:kuick_studio_export_flutter/core/api_result.dart';
import 'package:kuick_studio_export_flutter/domain/usecases/notifications_readall_usecase.dart';
import 'package:kuick_studio_export_flutter/data/repositories/notifications_readall_repository_impl.dart';
import 'package:kuick_studio_export_flutter/domain/usecases/notifications_unreadcount_usecase.dart';
import 'package:kuick_studio_export_flutter/data/repositories/notifications_unreadcount_repository_impl.dart';
import 'package:qlib/qlib.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:app_di/app_di.dart';
import 'package:kuick_studio_export_flutter/state/app/app_bloc.dart';
import 'package:app_router/app_router.dart';
import 'package:kuick_studio_export_flutter/state/pages/notifications/notifications_bloc.dart';

part 'notifications_scene_event.dart';
part 'notifications_scene_state.dart';

class NotificationsSceneBloc extends Bloc<NotificationsSceneEvent,
  NotificationsSceneState>
  with ClosedBlocGuard<NotificationsSceneEvent, NotificationsSceneState> {
    final NotificationsBloc pageBloc;

      NotificationsSceneBloc({
      
      required this.pageBloc,
      }) : super(NotificationsSceneState.initial()) {
      
          on<NotificationsSceneFormInputDataEvent>(_onFormInputData);
          on<NotificationsSceneFormHeaderDataEvent>(_onFormHeaderData);
          on<NotificationsSceneFormMetaDataEvent>(_onFormMetaData);
          on<NotificationsSceneFormModelEvent>(_onFormModel);
            on<NotificationsSceneTrigger450ade7e709744c9OnLoadEvent>(_onTrigger450ade7e709744c9OnLoad);
            on<NotificationsSceneTrigger566f06c8d0614103OnLoadEvent>(_onTrigger566f06c8d0614103OnLoad);
            on<NotificationsSceneTriggeraf38d47d4bc54dfbOnClickEvent>(_onTriggeraf38d47d4bc54dfbOnClick);
            on<NotificationsSceneTrigger01A1D40ECD1C75FB924433A6E057D20AOnLoadEvent>(_onTrigger01A1D40ECD1C75FB924433A6E057D20AOnLoad);
              // Run onLoad trigger on initial mount (matching React's useEffect on mount)
              this.add(NotificationsSceneTrigger450ade7e709744c9OnLoadEvent());
              // Run onLoad trigger on initial mount (matching React's useEffect on mount)
              this.add(NotificationsSceneTrigger566f06c8d0614103OnLoadEvent());
              // Run onLoad trigger on initial mount (matching React's useEffect on mount)
              this.add(NotificationsSceneTrigger01A1D40ECD1C75FB924433A6E057D20AOnLoadEvent());
                }



                      FutureOr<void> _onFormInputData(
                        NotificationsSceneFormInputDataEvent event,
                        Emitter<NotificationsSceneState> emit,
                          ) {
                          emit(state.copyWith(formInputData: event.value));
                          }
                      FutureOr<void> _onFormHeaderData(
                        NotificationsSceneFormHeaderDataEvent event,
                        Emitter<NotificationsSceneState> emit,
                          ) {
                          emit(state.copyWith(formHeaderData: event.value));
                          }
                      FutureOr<void> _onFormMetaData(
                        NotificationsSceneFormMetaDataEvent event,
                        Emitter<NotificationsSceneState> emit,
                          ) {
                          emit(state.copyWith(formMetaData: event.value));
                          }
                      FutureOr<void> _onFormModel(
                        NotificationsSceneFormModelEvent event,
                        Emitter<NotificationsSceneState> emit,
                          ) {
                          emit(state.copyWith(formModel: event.value));
                          }

                          FutureOr<void> _onTrigger450ade7e709744c9OnLoad(
                            NotificationsSceneTrigger450ade7e709744c9OnLoadEvent event,
                            Emitter<NotificationsSceneState> emit,
                              ) async {
                                      var l_noticationData = di<AppBloc>().state.noticationData;
  dynamic meNotificationsResult;
        meNotificationsResult = await MeNotificationsUseCase(repository: MeNotificationsRepositoryImpl()).call(
          {
          "page": 1,
          "per_page": 20
        },
          headers: {
              "Authorization": "Bearer ${di<AppBloc>().state.token}"
            },
          dynamicUrl: "${di<AppBloc>().state.baseUrl}/me/notifications",
        );
      if ((((meNotificationsResult?.statusCode ?? qJsonPath((meNotificationsResult.dataOrNull as dynamic), const <Object>['statusCode']))).toString() == (200).toString())) {
      if (((qJsonPath((meNotificationsResult.dataOrNull as dynamic), const <Object>['data', 'status'])).toString() == ('success').toString())) {
        l_noticationData = AppNoticationData.listFromJsonValue(qJsonPath((meNotificationsResult.dataOrNull as dynamic), const <Object>['data', 'data']));
        di<AppBloc>().add(AppNoticationDataEvent(l_noticationData));
      }
      }
 }
                          FutureOr<void> _onTrigger566f06c8d0614103OnLoad(
                            NotificationsSceneTrigger566f06c8d0614103OnLoadEvent event,
                            Emitter<NotificationsSceneState> emit,
                              ) async {
                                dynamic notificationsReadallResult;
        notificationsReadallResult = await NotificationsReadallUseCase(repository: NotificationsReadallRepositoryImpl()).call(
          {},
          headers: {
              "Authorization": "Bearer ${di<AppBloc>().state.token}",
              "Cache-Control": "no-cache",
              "User-Agent": "KuickStudio/1.0",
              "Accept": "*/*",
              "Accept-Encoding": "gzip, deflate, br",
              "Connection": "keep-alive"
            },
          dynamicUrl: "${di<AppBloc>().state.baseUrl}/me/notifications/read-all",
        );
      if ((((notificationsReadallResult?.statusCode ?? qJsonPath((notificationsReadallResult.dataOrNull as dynamic), const <Object>['statusCode']))).toString() == (200).toString())) {
      if (((qJsonPath((notificationsReadallResult.dataOrNull as dynamic), const <Object>['data', 'status'])).toString() == ('success').toString())) {
      }
      }
 }
                          FutureOr<void> _onTriggeraf38d47d4bc54dfbOnClick(
                            NotificationsSceneTriggeraf38d47d4bc54dfbOnClickEvent event,
                            Emitter<NotificationsSceneState> emit,
                              ) {
                                    di.get<AppRouter>().back();
 }
                          FutureOr<void> _onTrigger01A1D40ECD1C75FB924433A6E057D20AOnLoad(
                            NotificationsSceneTrigger01A1D40ECD1C75FB924433A6E057D20AOnLoadEvent event,
                            Emitter<NotificationsSceneState> emit,
                              ) async {
                                      var l_unreadNotification = pageBloc.state.unreadNotification;
  dynamic notificationsUnreadcountResult;
        notificationsUnreadcountResult = await NotificationsUnreadcountUseCase(repository: NotificationsUnreadcountRepositoryImpl()).call(
          {},
          headers: {
              "Authorization": "Bearer ${di<AppBloc>().state.token}"
            },
          dynamicUrl: "${di<AppBloc>().state.baseUrl}/me/notifications/unread-count",
        );
      if (notificationsUnreadcountResult?.isSuccess == true) {
        final data = notificationsUnreadcountResult.dataOrNull;
      if (((qJsonPath((notificationsUnreadcountResult.dataOrNull as dynamic), const <Object>['data', 'status'])).toString() == ('success').toString())) {
        l_unreadNotification = (getInt((qJsonPath((notificationsUnreadcountResult.dataOrNull as dynamic), const <Object>['data', 'data']))?.toString()) ?? 0);
        pageBloc.add(NotificationsUnreadNotificationEvent(l_unreadNotification));
      }
      } else {
      }
 }


                                  }

