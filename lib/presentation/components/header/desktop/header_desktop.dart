import 'package:flutter/widgets.dart' hide FormState;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:qlib/qlib.dart';
import 'header_scene.dart';
import 'package:kuick_studio_export_flutter/state/components/header/header_bloc.dart';

class HeaderDesktop extends StatelessWidget {
  const HeaderDesktop({super.key});

  @override
  Widget build(BuildContext context) {
    return QBlocSelector<HeaderBloc, HeaderState, Scene>(
      selector: (state) => state.currentScene,
      builder: (context, currentScene) {
        switch (currentScene) {
          case Scene.headerScene:
            return const HeaderSceneDesktop();
          default:
            return const HeaderSceneDesktop();
        }
      },
    );
  }
}
