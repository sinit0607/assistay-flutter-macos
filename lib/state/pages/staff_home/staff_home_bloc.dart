import 'dart:async';
import 'package:flutter/material.dart' hide Icons;
import 'package:equatable/equatable.dart';
import 'package:kuick_studio_export_flutter/state/pages/staff_home/models/staff_home_user_category.dart';
export 'package:kuick_studio_export_flutter/state/pages/staff_home/models/staff_home_user_category.dart';
import
'package:flutter_bloc/flutter_bloc.dart';
import 'package:kuick_studio_export_flutter/core/closed_bloc_guard.dart';


import 'package:kuick_studio_export_flutter/domain/usecases/desk_requests_usecase.dart';
import 'package:kuick_studio_export_flutter/data/repositories/desk_requests_repository_impl.dart';
import 'package:kuick_studio_export_flutter/core/api_result.dart';
import 'package:kuick_studio_export_flutter/domain/usecases/service_requests_usecase.dart';
import 'package:kuick_studio_export_flutter/data/repositories/service_requests_repository_impl.dart';
import 'package:kuick_studio_export_flutter/domain/usecases/desk_summary_usecase.dart';
import 'package:kuick_studio_export_flutter/data/repositories/desk_summary_repository_impl.dart';
import 'package:kuick_studio_export_flutter/domain/usecases/me_devices_usecase.dart';
import 'package:kuick_studio_export_flutter/data/repositories/me_devices_repository_impl.dart';
import 'package:kuick_studio_export_flutter/domain/usecases/notifications_unreadcount_usecase.dart';
import 'package:kuick_studio_export_flutter/data/repositories/notifications_unreadcount_repository_impl.dart';
import 'package:app_router/app_router.dart';
import 'package:app_di/app_di.dart';
import 'package:kuick_studio_export_flutter/state/app/app_bloc.dart';
import 'package:kuick_studio_export_flutter/push/q_push.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:qlib/qlib.dart';

part 'staff_home_event.dart';
part 'staff_home_state.dart';

class StaffHomeBloc extends Bloc<StaffHomeEvent,
  StaffHomeState>
  with ClosedBlocGuard<StaffHomeEvent, StaffHomeState> {

      StaffHomeBloc() : super(StaffHomeState.initial()) {
      
          on<StaffHomeCurrentSceneEvent>(_onCurrentScene);
          on<StaffHomeUserCategoryEvent>(_onUserCategory);
          on<StaffHomeNotiReadCountEvent>(_onNotiReadCount);
            on<StaffHomeTrigger01A196D6E60473A7924E416F99CB2662OnClickEvent>(_onTrigger01A196D6E60473A7924E416F99CB2662OnClick);
            on<StaffHomeTrigger01A1CFBACB7C746BA1ED5C660F7F188FOnLoadEvent>(_onTrigger01A1CFBACB7C746BA1ED5C660F7F188FOnLoad);
              // Run onLoad trigger on initial mount (matching React's useEffect on mount)
              this.add(StaffHomeTrigger01A1CFBACB7C746BA1ED5C660F7F188FOnLoadEvent());
                }



                      FutureOr<void> _onCurrentScene(
                        StaffHomeCurrentSceneEvent event,
                        Emitter<StaffHomeState> emit,
                          ) {
                          emit(state.copyWith(currentScene: event.value));
                          }
                      FutureOr<void> _onUserCategory(
                        StaffHomeUserCategoryEvent event,
                        Emitter<StaffHomeState> emit,
                          ) {
                          emit(state.copyWith(userCategory: event.value));
                          }
                      FutureOr<void> _onNotiReadCount(
                        StaffHomeNotiReadCountEvent event,
                        Emitter<StaffHomeState> emit,
                          ) {
                          emit(state.copyWith(notiReadCount: event.value));
                          }

                          FutureOr<void> _onTrigger01A196D6E60473A7924E416F99CB2662OnClick(
                            StaffHomeTrigger01A196D6E60473A7924E416F99CB2662OnClickEvent event,
                            Emitter<StaffHomeState> emit,
                              ) {
                                    di.get<AppRouter>().toNamed('staff-request-pending', data: {"allowBackNavigation":true});
 }
                          FutureOr<void> _onTrigger01A1CFBACB7C746BA1ED5C660F7F188FOnLoad(
                            StaffHomeTrigger01A1CFBACB7C746BA1ED5C660F7F188FOnLoadEvent event,
                            Emitter<StaffHomeState> emit,
                              ) async {
                                dynamic meDevicesResult;
      // Get Device Token (Push Notifications, DP-017)
      final String? l_deviceToken = await QPush.getDeviceToken(
        askPermission: true,
      );
      final bool l_deviceTokenSuccess = l_deviceToken != null && l_deviceToken.isNotEmpty;
      if (l_deviceToken != null && l_deviceToken.isNotEmpty) {
        di<AppBloc>().add(AppDeviceTokenEvent(l_deviceToken ?? ''));
      }
      if (l_deviceTokenSuccess) {
        meDevicesResult = await MeDevicesUseCase(repository: MeDevicesRepositoryImpl()).call(
          {
          "token": l_deviceToken,
          "platform": di<AppBloc>().state.deviceType,
          "app": "staff"
        },
          headers: {
              "Content-Type": "application/json",
              "Authorization": "Bearer ${di<AppBloc>().state.token}"
            },
          dynamicUrl: "${di<AppBloc>().state.baseUrl}/me/devices",
        );
      if (meDevicesResult?.isSuccess == true) {
      } else {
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
