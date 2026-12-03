import 'package:flutter/widgets.dart' hide FormState;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:qlib/qlib.dart';
import 'video_show_scene.dart';
import 'package:kuick_studio_export_flutter/state/modals/video_show/video_show_bloc.dart';

class VideoShowDesktop extends StatelessWidget {
  const VideoShowDesktop({super.key});

  @override
  Widget build(BuildContext context) {
    return QBlocSelector<VideoShowBloc, VideoShowState, Scene>(
      selector: (state) => state.currentScene,
      builder: (context, currentScene) {
        switch (currentScene) {
          case Scene.videoShowScene:
            return const VideoShowSceneDesktop();
          default:
            return const VideoShowSceneDesktop();
        }
      },
    );
  }
}
