import 'package:flutter/widgets.dart';
import 'package:kuick_studio_export_flutter/presentation/utils/responsive_layout.dart';
import 'package:kuick_studio_export_flutter/state/components/proof_card_audio/proof_card_audio_bloc.dart';
import 'mobile/proof_card_audio_mobile.dart';
import 'tablet/proof_card_audio_tablet.dart';
import 'desktop/proof_card_audio_desktop.dart';
import 'package:qlib/qlib.dart';

class ProofCardAudio extends StatelessWidget {
  const ProofCardAudio({super.key});

  @override
  Widget build(BuildContext context) {
    return QBlocProvider<ProofCardAudioBloc>(
      create: (context) => ProofCardAudioBloc(),
      child: ResponsiveLayout(
        mobile: (_) => ProofCardAudioMobile(),
        tablet: (_) => ProofCardAudioTablet(),
        desktop: (_) => ProofCardAudioDesktop(),
      ),
    );
  }
}

