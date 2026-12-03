import 'dart:async';
import 'package:flutter/material.dart' hide Icons;
import 'package:equatable/equatable.dart';
import
'package:flutter_bloc/flutter_bloc.dart';
import 'package:kuick_studio_export_flutter/core/closed_bloc_guard.dart';


import 'package:kuick_studio_export_flutter/domain/usecases/admin_staff_get_usecase.dart';
import 'package:kuick_studio_export_flutter/data/repositories/admin_staff_get_repository_impl.dart';
import 'package:kuick_studio_export_flutter/core/api_result.dart';
import 'package:app_router/app_router.dart';
import 'package:app_di/app_di.dart';
import 'package:kuick_studio_export_flutter/state/app/app_bloc.dart';

part 'staff_list_event.dart';
part 'staff_list_state.dart';

class StaffListBloc extends Bloc<StaffListEvent,
  StaffListState>
  with ClosedBlocGuard<StaffListEvent, StaffListState> {

      StaffListBloc() : super(StaffListState.initial()) {
      
          on<StaffListCurrentSceneEvent>(_onCurrentScene);
            on<StaffListTrigger01A1885352C470F9B887709C41884B14OnClickEvent>(_onTrigger01A1885352C470F9B887709C41884B14OnClick);
            on<StaffListTrigger01A18C809CD679BFB9F0B6037B639138OnHoverEvent>(_onTrigger01A18C809CD679BFB9F0B6037B639138OnHover);
            on<StaffListTrigger01A1C4C116B678EFA90D9BF5A09AECB1OnClickEvent>(_onTrigger01A1C4C116B678EFA90D9BF5A09AECB1OnClick);
                }



                      FutureOr<void> _onCurrentScene(
                        StaffListCurrentSceneEvent event,
                        Emitter<StaffListState> emit,
                          ) {
                          emit(state.copyWith(currentScene: event.value));
                          }

                          FutureOr<void> _onTrigger01A1885352C470F9B887709C41884B14OnClick(
                            StaffListTrigger01A1885352C470F9B887709C41884B14OnClickEvent event,
                            Emitter<StaffListState> emit,
                              ) {
                                    di.get<AppRouter>().back();
 }
                          FutureOr<void> _onTrigger01A18C809CD679BFB9F0B6037B639138OnHover(
                            StaffListTrigger01A18C809CD679BFB9F0B6037B639138OnHoverEvent event,
                            Emitter<StaffListState> emit,
                              ) {
                               }
                          FutureOr<void> _onTrigger01A1C4C116B678EFA90D9BF5A09AECB1OnClick(
                            StaffListTrigger01A1C4C116B678EFA90D9BF5A09AECB1OnClickEvent event,
                            Emitter<StaffListState> emit,
                              ) {
                                    di.get<AppRouter>().toNamed('add-staff', data: {"allowBackNavigation":true});
 }


                                  }

