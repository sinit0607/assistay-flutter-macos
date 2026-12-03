import 'dart:async';
import 'package:flutter/material.dart' hide Icons;
import 'package:equatable/equatable.dart';
import
'package:flutter_bloc/flutter_bloc.dart';
import 'package:kuick_studio_export_flutter/core/closed_bloc_guard.dart';


import 'package:kuick_studio_export_flutter/domain/usecases/requests_id_get_usecase.dart';
import 'package:kuick_studio_export_flutter/data/repositories/requests_id_get_repository_impl.dart';
import 'package:kuick_studio_export_flutter/core/api_result.dart';
import 'package:kuick_studio_export_flutter/domain/usecases/id_attachments_usecase.dart';
import 'package:kuick_studio_export_flutter/data/repositories/id_attachments_repository_impl.dart';
import 'package:kuick_studio_export_flutter/domain/usecases/id_complete_post_usecase.dart';
import 'package:kuick_studio_export_flutter/data/repositories/id_complete_post_repository_impl.dart';
import 'package:kuick_studio_export_flutter/domain/usecases/id_cancel_usecase.dart';
import 'package:kuick_studio_export_flutter/data/repositories/id_cancel_repository_impl.dart';

part 'request_page_new_event.dart';
part 'request_page_new_state.dart';

class RequestPageNewBloc extends Bloc<RequestPageNewEvent,
  RequestPageNewState>
  with ClosedBlocGuard<RequestPageNewEvent, RequestPageNewState> {

      RequestPageNewBloc() : super(RequestPageNewState.initial()) {
      
          on<RequestPageNewCurrentSceneEvent>(_onCurrentScene);
                }



                      FutureOr<void> _onCurrentScene(
                        RequestPageNewCurrentSceneEvent event,
                        Emitter<RequestPageNewState> emit,
                          ) {
                          emit(state.copyWith(currentScene: event.value));
                          }



                                  }

