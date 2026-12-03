import 'dart:async';
import 'package:flutter/material.dart' hide Icons;
import 'package:equatable/equatable.dart';
import
'package:flutter_bloc/flutter_bloc.dart';
import 'package:kuick_studio_export_flutter/core/closed_bloc_guard.dart';


import 'package:kuick_studio_export_flutter/domain/usecases/categories_id_usecase.dart';
import 'package:kuick_studio_export_flutter/data/repositories/categories_id_repository_impl.dart';
import 'package:kuick_studio_export_flutter/core/api_result.dart';
import 'package:qlib/qlib.dart';

part 'delete_admin_settings_event.dart';
part 'delete_admin_settings_state.dart';

class DeleteAdminSettingsBloc extends Bloc<DeleteAdminSettingsEvent,
  DeleteAdminSettingsState>
  with ClosedBlocGuard<DeleteAdminSettingsEvent, DeleteAdminSettingsState>,
    QEffectEmitter<DeleteAdminSettingsEvent, DeleteAdminSettingsState> {

      DeleteAdminSettingsBloc() : super(DeleteAdminSettingsState.initial()) {
      
          on<DeleteAdminSettingsCurrentSceneEvent>(_onCurrentScene);
          on<DeleteAdminSettingsDeleteIdEvent>(_onDeleteId);
          on<DeleteAdminSettingsActionNameEvent>(_onActionName);
          on<DeleteAdminSettingsRouteNameEvent>(_onRouteName);
            on<DeleteAdminSettingsTrigger01A1A1301DDB7179BD0345E115A06E38OnClickEvent>(_onTrigger01A1A1301DDB7179BD0345E115A06E38OnClick);
                }



                      FutureOr<void> _onCurrentScene(
                        DeleteAdminSettingsCurrentSceneEvent event,
                        Emitter<DeleteAdminSettingsState> emit,
                          ) {
                          emit(state.copyWith(currentScene: event.value));
                          }
                      FutureOr<void> _onDeleteId(
                        DeleteAdminSettingsDeleteIdEvent event,
                        Emitter<DeleteAdminSettingsState> emit,
                          ) {
                          emit(state.copyWith(deleteId: event.value));
                          }
                      FutureOr<void> _onActionName(
                        DeleteAdminSettingsActionNameEvent event,
                        Emitter<DeleteAdminSettingsState> emit,
                          ) {
                          emit(state.copyWith(actionName: event.value));
                          }
                      FutureOr<void> _onRouteName(
                        DeleteAdminSettingsRouteNameEvent event,
                        Emitter<DeleteAdminSettingsState> emit,
                          ) {
                          emit(state.copyWith(routeName: event.value));
                          }

                          FutureOr<void> _onTrigger01A1A1301DDB7179BD0345E115A06E38OnClick(
                            DeleteAdminSettingsTrigger01A1A1301DDB7179BD0345E115A06E38OnClickEvent event,
                            Emitter<DeleteAdminSettingsState> emit,
                              ) {
                                    emitEffect(const UiEffect.dismissModal());
 }


                                  }

