import 'dart:async';
import 'package:flutter/material.dart' hide Icons;
import 'package:equatable/equatable.dart';
import 'package:qlib/qlib.dart';
import
'package:flutter_bloc/flutter_bloc.dart';
import 'package:kuick_studio_export_flutter/core/closed_bloc_guard.dart';


import 'package:kuick_studio_export_flutter/domain/usecases/categories_id_usecase.dart';
import 'package:kuick_studio_export_flutter/data/repositories/categories_id_repository_impl.dart';
import 'package:kuick_studio_export_flutter/core/api_result.dart';
import 'package:qlib/qlib.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:app_router/app_router.dart';
import 'package:app_di/app_di.dart';
import 'package:kuick_studio_export_flutter/state/app/app_bloc.dart';
import 'package:kuick_studio_export_flutter/state/modals/delete_admin_settings/delete_admin_settings_bloc.dart';

part 'delete_admin_settings_scene_event.dart';
part 'delete_admin_settings_scene_state.dart';

class DeleteAdminSettingsSceneBloc extends Bloc<DeleteAdminSettingsSceneEvent,
  DeleteAdminSettingsSceneState>
  with ClosedBlocGuard<DeleteAdminSettingsSceneEvent, DeleteAdminSettingsSceneState>,
    QEffectEmitter<DeleteAdminSettingsSceneEvent, DeleteAdminSettingsSceneState> {
    final DeleteAdminSettingsBloc pageBloc;

      DeleteAdminSettingsSceneBloc({
      
      required this.pageBloc,
      }) : super(DeleteAdminSettingsSceneState.initial()) {
      
            on<DeleteAdminSettingsSceneTrigger6504101290fb40edOnClickEvent>(_onTrigger6504101290fb40edOnClick);
            on<DeleteAdminSettingsSceneTriggera9f4a6d2f12148f0OnClickEvent>(_onTriggera9f4a6d2f12148f0OnClick);
            on<DeleteAdminSettingsSceneTrigger01A1A1301DDB7179BD0345E115A06E38OnClickEvent>(_onTrigger01A1A1301DDB7179BD0345E115A06E38OnClick);
                }




                          FutureOr<void> _onTrigger6504101290fb40edOnClick(
                            DeleteAdminSettingsSceneTrigger6504101290fb40edOnClickEvent event,
                            Emitter<DeleteAdminSettingsSceneState> emit,
                              ) async {
                                      var l_toast = di<AppBloc>().state.toast;
  dynamic categoriesIdResult;
        categoriesIdResult = await CategoriesIdUseCase(repository: CategoriesIdRepositoryImpl()).call(
          {},
          headers: {
              "Authorization": "Bearer ${di<AppBloc>().state.token}",
              "Cache-Control": "no-cache",
              "User-Agent": "KuickStudio/1.0",
              "Accept": "*/*",
              "Accept-Encoding": "gzip, deflate, br",
              "Connection": "keep-alive"
            },
          dynamicUrl: "${di<AppBloc>().state.baseUrl}/admin/pageBloc.state.routeName/pageBloc.state.deleteId",
        );
      if ((((categoriesIdResult?.statusCode ?? qJsonPath((categoriesIdResult.dataOrNull as dynamic), const <Object>['statusCode']))).toString() == (200).toString())) {
      if (((qJsonPath((categoriesIdResult.dataOrNull as dynamic), const <Object>['data', 'status'])).toString() == ('success').toString())) {
        l_toast = (di<AppBloc>().state.toast).copyWith(
          msg: (qJsonPath((categoriesIdResult.dataOrNull as dynamic), const <Object>['data', 'msg']))?.toString() ?? '',
          status: (qJsonPath((categoriesIdResult.dataOrNull as dynamic), const <Object>['data', 'status']))?.toString() ?? '',
        );
        di<AppBloc>().add(AppToastEvent(l_toast));
      di.get<AppRouter>().back();
      emitEffect(const UiEffect.dismissModal());
      }
      }
      else {
        l_toast = ((di<AppBloc>().state.toast).copyWith(
          msg: (qJsonPath((categoriesIdResult.dataOrNull as dynamic), const <Object>['data', 'msg']))?.toString() ?? '',
          status: (qJsonPath((categoriesIdResult.dataOrNull as dynamic), const <Object>['data', 'status']))?.toString() ?? '',
        )).copyWith(
          msg: (qJsonPath((categoriesIdResult.dataOrNull as dynamic), const <Object>['data', 'msg']))?.toString() ?? '',
          status: (qJsonPath((categoriesIdResult.dataOrNull as dynamic), const <Object>['data', 'status']))?.toString() ?? '',
        );
        di<AppBloc>().add(AppToastEvent(l_toast));
      }
      emitEffect(const UiEffect.toast(componentId: '01A187BA0501768FB4F22B7010E83351'));
 }
                          FutureOr<void> _onTriggera9f4a6d2f12148f0OnClick(
                            DeleteAdminSettingsSceneTriggera9f4a6d2f12148f0OnClickEvent event,
                            Emitter<DeleteAdminSettingsSceneState> emit,
                              ) {
                                    emitEffect(const UiEffect.dismissModal());
 }
                          FutureOr<void> _onTrigger01A1A1301DDB7179BD0345E115A06E38OnClick(
                            DeleteAdminSettingsSceneTrigger01A1A1301DDB7179BD0345E115A06E38OnClickEvent event,
                            Emitter<DeleteAdminSettingsSceneState> emit,
                              ) {
                                    emitEffect(const UiEffect.dismissModal());
 }


                                  }

