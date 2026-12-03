import 'package:flutter/widgets.dart';
import 'package:kuick_studio_export_flutter/presentation/utils/responsive_layout.dart';
import 'package:kuick_studio_export_flutter/state/modals/proof_upload_photo/proof_upload_photo_bloc.dart';
import 'package:qlib/qlib.dart';

import 'mobile/proof_upload_photo_mobile.dart';
import 'tablet/proof_upload_photo_tablet.dart';
import 'desktop/proof_upload_photo_desktop.dart';

class ProofUploadPhoto extends StatelessWidget {
  const ProofUploadPhoto({super.key});

  @override
  Widget build(BuildContext context) {
    return QBlocProvider<ProofUploadPhotoBloc>(
      create: (context) => ProofUploadPhotoBloc(),
      child: ResponsiveLayout(
        mobile: (_) => const ProofUploadPhotoMobile(),
        tablet: (_) => const ProofUploadPhotoTablet(),
        desktop: (_) => const ProofUploadPhotoDesktop(),
      ),
    );
  }
}

