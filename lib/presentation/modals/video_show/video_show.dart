import 'package:flutter/widgets.dart';
import 'package:kuick_studio_export_flutter/presentation/utils/responsive_layout.dart';
import 'package:kuick_studio_export_flutter/state/modals/video_show/video_show_bloc.dart';
import 'package:qlib/qlib.dart';

import 'mobile/video_show_mobile.dart';
import 'tablet/video_show_tablet.dart';
import 'desktop/video_show_desktop.dart';

class VideoShow extends StatelessWidget {
  const VideoShow({super.key});

  @override
  Widget build(BuildContext context) {
    return QBlocProvider<VideoShowBloc>(
      create: (context) => VideoShowBloc(),
      child: ResponsiveLayout(
        mobile: (_) => const VideoShowMobile(),
        tablet: (_) => const VideoShowTablet(),
        desktop: (_) => const VideoShowDesktop(),
      ),
    );
  }
}

