import 'package:flutter/widgets.dart';
import 'package:kuick_studio_export_flutter/presentation/utils/responsive_layout.dart';
import 'package:kuick_studio_export_flutter/state/modals/audio_play/audio_play_bloc.dart';
import 'package:qlib/qlib.dart';

import 'mobile/audio_play_mobile.dart';
import 'tablet/audio_play_tablet.dart';
import 'desktop/audio_play_desktop.dart';

class AudioPlay extends StatelessWidget {
  const AudioPlay({super.key});

  @override
  Widget build(BuildContext context) {
    return QBlocProvider<AudioPlayBloc>(
      create: (context) => AudioPlayBloc(),
      child: ResponsiveLayout(
        mobile: (_) => const AudioPlayMobile(),
        tablet: (_) => const AudioPlayTablet(),
        desktop: (_) => const AudioPlayDesktop(),
      ),
    );
  }
}

