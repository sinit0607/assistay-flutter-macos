import 'dart:async';
import 'package:flutter/material.dart' hide Icons;
import 'package:equatable/equatable.dart';
import
'package:flutter_bloc/flutter_bloc.dart';
import 'package:kuick_studio_export_flutter/core/closed_bloc_guard.dart';




part 'category_event.dart';
part 'category_state.dart';

class CategoryBloc extends Bloc<CategoryEvent,
  CategoryState>
  with ClosedBlocGuard<CategoryEvent, CategoryState> {

      CategoryBloc() : super(CategoryState.initial()) {
      
          on<CategoryCurrentSceneEvent>(_onCurrentScene);
                }



                      FutureOr<void> _onCurrentScene(
                        CategoryCurrentSceneEvent event,
                        Emitter<CategoryState> emit,
                          ) {
                          emit(state.copyWith(currentScene: event.value));
                          }



                                  }

