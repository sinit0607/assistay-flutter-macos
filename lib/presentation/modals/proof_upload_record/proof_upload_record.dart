import 'package:flutter/widgets.dart';
import 'package:kuick_studio_export_flutter/presentation/utils/responsive_layout.dart';
import 'package:kuick_studio_export_flutter/state/modals/proof_upload_record/proof_upload_record_bloc.dart';
import 'package:qlib/qlib.dart';

import 'mobile/proof_upload_record_mobile.dart';
import 'tablet/proof_upload_record_tablet.dart';
import 'desktop/proof_upload_record_desktop.dart';

class ProofUploadRecord extends StatelessWidget {
  const ProofUploadRecord({super.key});

  @override
  Widget build(BuildContext context) {
    return QBlocProvider<ProofUploadRecordBloc>(
      create: (context) => ProofUploadRecordBloc(),
      child: ResponsiveLayout(
        mobile: (_) => const ProofUploadRecordMobile(),
        tablet: (_) => const ProofUploadRecordTablet(),
        desktop: (_) => const ProofUploadRecordDesktop(),
      ),
    );
  }
}

