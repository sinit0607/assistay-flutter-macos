import 'package:flutter/widgets.dart' hide FormState;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:qlib/qlib.dart';
import 'detail_staff_scene.dart';
import 'package:kuick_studio_export_flutter/state/modals/detail_staff/detail_staff_bloc.dart';

class DetailStaffDesktop extends StatelessWidget {
  const DetailStaffDesktop({super.key});

  @override
  Widget build(BuildContext context) {
    return QBlocSelector<DetailStaffBloc, DetailStaffState, Scene>(
      selector: (state) => state.currentScene,
      builder: (context, currentScene) {
        switch (currentScene) {
          case Scene.detailStaffScene:
            return const DetailStaffSceneDesktop();
          default:
            return const DetailStaffSceneDesktop();
        }
      },
    );
  }
}
