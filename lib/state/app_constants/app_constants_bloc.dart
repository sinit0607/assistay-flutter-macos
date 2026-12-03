import 'dart:async';
import 'package:flutter/material.dart' hide Icons;
import 'package:equatable/equatable.dart';
import
'package:flutter_bloc/flutter_bloc.dart';
import 'package:kuick_studio_export_flutter/core/closed_bloc_guard.dart';




part 'app_constants_event.dart';
part 'app_constants_state.dart';

class AppConstantsBloc extends Bloc<AppConstantsEvent,
  AppConstantsState>
  with ClosedBlocGuard<AppConstantsEvent, AppConstantsState> {

      AppConstantsBloc() : super(AppConstantsState.initial()) {
      
                }






                                  }

