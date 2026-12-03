import 'package:flutter/material.dart' hide Icons, FormState;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kuick_studio_export_flutter/state/elements/test_scene/test_scene_bloc.dart';

import 'package:qlib/qlib.dart';
import 'package:app_router/app_router.dart';
import 'package:app_di/app_di.dart';

class TestSceneDesktop extends StatelessWidget {

  const TestSceneDesktop({super.key});

  @override
  Widget build(BuildContext context) {
    return QBlocProvider<TestSceneBloc>(
      create: (context) => TestSceneBloc(),
      child: Builder(
        builder: (context) {
          
          return Material(
            color: Colors.transparent,
            child: QContainer(children: [],)
          );
        }
      ),
    );
  }
}
