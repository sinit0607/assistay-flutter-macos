import 'package:flutter/widgets.dart';
import 'package:kuick_studio_export_flutter/presentation/utils/responsive_layout.dart';
import 'package:kuick_studio_export_flutter/state/components/proof_card_video/proof_card_video_bloc.dart';
import 'mobile/proof_card_video_mobile.dart';
import 'tablet/proof_card_video_tablet.dart';
import 'desktop/proof_card_video_desktop.dart';
import 'package:qlib/qlib.dart';

class ProofCardVideo extends StatelessWidget {
  const ProofCardVideo({super.key});

  @override
  Widget build(BuildContext context) {
    return QBlocProvider<ProofCardVideoBloc>(
      create: (context) => ProofCardVideoBloc(),
      child: ResponsiveLayout(
        mobile: (_) => ProofCardVideoMobile(),
        tablet: (_) => ProofCardVideoTablet(),
        desktop: (_) => ProofCardVideoDesktop(),
      ),
    );
  }
}

