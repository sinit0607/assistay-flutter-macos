import 'dart:async';
import 'package:flutter/material.dart' hide Icons;
import 'package:equatable/equatable.dart';
import
'package:flutter_bloc/flutter_bloc.dart';
import 'package:kuick_studio_export_flutter/core/closed_bloc_guard.dart';




part 'image_display_event.dart';
part 'image_display_state.dart';

class ImageDisplayBloc extends Bloc<ImageDisplayEvent,
  ImageDisplayState>
  with ClosedBlocGuard<ImageDisplayEvent, ImageDisplayState> {

      ImageDisplayBloc() : super(ImageDisplayState.initial()) {
      
          on<ImageDisplayCurrentSceneEvent>(_onCurrentScene);
          on<ImageDisplayLinkEvent>(_onLink);
          on<ImageDisplayImageFileNameEvent>(_onImageFileName);
                }



                      FutureOr<void> _onCurrentScene(
                        ImageDisplayCurrentSceneEvent event,
                        Emitter<ImageDisplayState> emit,
                          ) {
                          emit(state.copyWith(currentScene: event.value));
                          }
                      FutureOr<void> _onLink(
                        ImageDisplayLinkEvent event,
                        Emitter<ImageDisplayState> emit,
                          ) {
                          emit(state.copyWith(link: event.value));
                          }
                      FutureOr<void> _onImageFileName(
                        ImageDisplayImageFileNameEvent event,
                        Emitter<ImageDisplayState> emit,
                          ) {
                          emit(state.copyWith(imageFileName: event.value));
                          }



                                  }

