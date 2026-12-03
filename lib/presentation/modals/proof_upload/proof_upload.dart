import 'package:flutter/widgets.dart';
import 'package:kuick_studio_export_flutter/presentation/utils/responsive_layout.dart';
import 'package:kuick_studio_export_flutter/state/modals/proof_upload/proof_upload_bloc.dart';
import 'package:qlib/qlib.dart';

import 'mobile/proof_upload_mobile.dart';
import 'tablet/proof_upload_tablet.dart';
import 'desktop/proof_upload_desktop.dart';

class ProofUpload extends StatelessWidget {
  const ProofUpload({super.key});

  @override
  Widget build(BuildContext context) {
    return QBlocProvider<ProofUploadBloc>(
      create: (context) => ProofUploadBloc(),
      child: ResponsiveLayout(
        mobile: (_) => const ProofUploadMobile(),
        tablet: (_) => const ProofUploadTablet(),
        desktop: (_) => const ProofUploadDesktop(),
      ),
    );
  }
}

