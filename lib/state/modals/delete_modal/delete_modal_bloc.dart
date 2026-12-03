import 'dart:async';
import 'package:flutter/material.dart' hide Icons;
import 'package:equatable/equatable.dart';
import
'package:flutter_bloc/flutter_bloc.dart';
import 'package:kuick_studio_export_flutter/core/closed_bloc_guard.dart';




part 'delete_modal_event.dart';
part 'delete_modal_state.dart';

class DeleteModalBloc extends Bloc<DeleteModalEvent,
  DeleteModalState>
  with ClosedBlocGuard<DeleteModalEvent, DeleteModalState> {

      DeleteModalBloc() : super(DeleteModalState.initial()) {
      
          on<DeleteModalCurrentSceneEvent>(_onCurrentScene);
          on<DeleteModalDeleteIdEvent>(_onDeleteId);
          on<DeleteModalRouteNameWillBeDeleteEvent>(_onRouteNameWillBeDelete);
                }



                      FutureOr<void> _onCurrentScene(
                        DeleteModalCurrentSceneEvent event,
                        Emitter<DeleteModalState> emit,
                          ) {
                          emit(state.copyWith(currentScene: event.value));
                          }
                      FutureOr<void> _onDeleteId(
                        DeleteModalDeleteIdEvent event,
                        Emitter<DeleteModalState> emit,
                          ) {
                          emit(state.copyWith(deleteId: event.value));
                          }
                      FutureOr<void> _onRouteNameWillBeDelete(
                        DeleteModalRouteNameWillBeDeleteEvent event,
                        Emitter<DeleteModalState> emit,
                          ) {
                          emit(state.copyWith(routeNameWillBeDelete: event.value));
                          }



                                  }

