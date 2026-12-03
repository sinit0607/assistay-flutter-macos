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

part 'notifications_event.dart';
part 'notifications_state.dart';

class NotificationsBloc extends Bloc<NotificationsEvent,
  NotificationsState>
  with ClosedBlocGuard<NotificationsEvent, NotificationsState> {

      NotificationsBloc() : super(NotificationsState.initial()) {
      
          on<NotificationsCurrentSceneEvent>(_onCurrentScene);
          on<NotificationsUnreadNotificationEvent>(_onUnreadNotification);
            on<NotificationsTrigger01A1D40ECD1C75FB924433A6E057D20AOnLoadEvent>(_onTrigger01A1D40ECD1C75FB924433A6E057D20AOnLoad);
              // Run onLoad trigger on initial mount (matching React's useEffect on mount)
              this.add(NotificationsTrigger01A1D40ECD1C75FB924433A6E057D20AOnLoadEvent());
                }



                      FutureOr<void> _onCurrentScene(
                        NotificationsCurrentSceneEvent event,
                        Emitter<NotificationsState> emit,
                          ) {
                          emit(state.copyWith(currentScene: event.value));
                          }
                      FutureOr<void> _onUnreadNotification(
                        NotificationsUnreadNotificationEvent event,
                        Emitter<NotificationsState> emit,
                          ) {
                          emit(state.copyWith(unreadNotification: event.value));
                          }

                          FutureOr<void> _onTrigger01A1D40ECD1C75FB924433A6E057D20AOnLoad(
                            NotificationsTrigger01A1D40ECD1C75FB924433A6E057D20AOnLoadEvent event,
                            Emitter<NotificationsState> emit,
                              ) async {
                                      var l_unreadNotification = state.unreadNotification;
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
        emit(state.copyWith(unreadNotification: l_unreadNotification));
      }
      } else {
      }
 }


                                  }

                                  Object? _jsonPath(Object? source, List<Object> path) {
                                    Object? value = source;
                                    for (final segment in path) {
                                    if (segment is int) {
                                    value = value is List && value.length > segment ? value[segment] : null;
                                    } else {
                                    value = value is Map ? value[segment] : null;
                                    }
                                    }
                                    return value;
                                    }

                                    List<Object?>? _jsonListSource(Object? value) {
                                      if (value is List) return value.cast<Object?>();
                                        if (value is Map) {
                                        final nested = value['data'] ?? value['items'] ?? value['records'] ??
                                        value['results'] ?? value['list'] ?? value['users'];
                                        if (nested is List) return nested.cast<Object?>();
                                          }
                                          return null;
                                          }
