import 'package:flutter/widgets.dart' hide FormState;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:qlib/qlib.dart';
import 'form_component_scene.dart';
import 'package:kuick_studio_export_flutter/state/components/form_component/form_component_bloc.dart';

class FormComponentDesktop extends StatelessWidget {
  const FormComponentDesktop({super.key});

  @override
  Widget build(BuildContext context) {
    return QBlocSelector<FormComponentBloc, FormComponentState, Scene>(
      selector: (state) => state.currentScene,
      builder: (context, currentScene) {
        switch (currentScene) {
          case Scene.formComponentScene:
            return const FormComponentSceneDesktop();
          default:
            return const FormComponentSceneDesktop();
        }
      },
    );
  }
}
