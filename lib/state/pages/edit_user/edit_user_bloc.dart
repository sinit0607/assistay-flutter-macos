import 'dart:async';
import 'package:flutter/material.dart' hide Icons;
import 'package:equatable/equatable.dart';
import 'package:qlib/qlib.dart';
import
'package:flutter_bloc/flutter_bloc.dart';
import 'package:kuick_studio_export_flutter/core/closed_bloc_guard.dart';


import 'package:kuick_studio_export_flutter/domain/usecases/users_id_usecase.dart';
import 'package:kuick_studio_export_flutter/data/repositories/users_id_repository_impl.dart';
import 'package:kuick_studio_export_flutter/core/api_result.dart';
import 'package:kuick_studio_export_flutter/domain/usecases/categories_id_patch_usecase.dart';
import 'package:kuick_studio_export_flutter/data/repositories/categories_id_patch_repository_impl.dart';
import 'package:qlib/qlib.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:app_router/app_router.dart';
import 'package:app_di/app_di.dart';
import 'package:kuick_studio_export_flutter/state/app/app_bloc.dart';

part 'edit_user_event.dart';
part 'edit_user_state.dart';

class EditUserBloc extends Bloc<EditUserEvent,
  EditUserState>
  with ClosedBlocGuard<EditUserEvent, EditUserState> {

      EditUserBloc() : super(EditUserState.initial()) {
      
          on<EditUserCurrentSceneEvent>(_onCurrentScene);
            on<EditUserTrigger01A1A04F07817DAF97F8FC09E2E79A6AOnClickEvent>(_onTrigger01A1A04F07817DAF97F8FC09E2E79A6AOnClick);
            on<EditUserTrigger01A1A050884A7664A711FE891B353279OnClickEvent>(_onTrigger01A1A050884A7664A711FE891B353279OnClick);
            on<EditUserTrigger01A19FEFEE3D71EB8C0BFB72E182F2DDFormSubmitEvent>(_onTrigger01A19FEFEE3D71EB8C0BFB72E182F2DDFormSubmit);
                }



                      FutureOr<void> _onCurrentScene(
                        EditUserCurrentSceneEvent event,
                        Emitter<EditUserState> emit,
                          ) {
                          emit(state.copyWith(currentScene: event.value));
                          }

                          FutureOr<void> _onTrigger01A1A04F07817DAF97F8FC09E2E79A6AOnClick(
                            EditUserTrigger01A1A04F07817DAF97F8FC09E2E79A6AOnClickEvent event,
                            Emitter<EditUserState> emit,
                              ) async {
                                dynamic categoriesIdPatchResult;
        categoriesIdPatchResult = await CategoriesIdPatchUseCase(repository: CategoriesIdPatchRepositoryImpl()).call(
          {
          "name": 1,
          "icon": 1,
          "color": 1,
          "sort_order": 0,
          "is_active": 0
        },
          headers: {
              "Content-Type": "application/json",
              "Authorization": "Bearer ${di<AppBloc>().state.token}"
            },
          dynamicUrl: "${di<AppBloc>().state.baseUrl}/admin/categories/:id",
        );
      if ((((categoriesIdPatchResult?.statusCode ?? qJsonPath((categoriesIdPatchResult.dataOrNull as dynamic), const <Object>['statusCode']))).toString() == (200).toString())) {
      if (((qJsonPath((categoriesIdPatchResult.dataOrNull as dynamic), const <Object>['data', 'status'])).toString() == ('success').toString())) {
      di.get<AppRouter>().toNamed('servives-list', data: {"allowBackNavigation":true});
      }
      }
 }
                          FutureOr<void> _onTrigger01A1A050884A7664A711FE891B353279OnClick(
                            EditUserTrigger01A1A050884A7664A711FE891B353279OnClickEvent event,
                            Emitter<EditUserState> emit,
                              ) {
                                    di.get<AppRouter>().back();
 }
                          FutureOr<void> _onTrigger01A19FEFEE3D71EB8C0BFB72E182F2DDFormSubmit(
                            EditUserTrigger01A19FEFEE3D71EB8C0BFB72E182F2DDFormSubmitEvent event,
                            Emitter<EditUserState> emit,
                              ) {
                               }


                                  }

