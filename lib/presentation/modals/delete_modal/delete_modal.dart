import 'package:flutter/widgets.dart';
import 'package:kuick_studio_export_flutter/presentation/utils/responsive_layout.dart';
import 'package:kuick_studio_export_flutter/state/modals/delete_modal/delete_modal_bloc.dart';
import 'package:qlib/qlib.dart';

import 'mobile/delete_modal_mobile.dart';
import 'tablet/delete_modal_tablet.dart';
import 'desktop/delete_modal_desktop.dart';

class DeleteModal extends StatelessWidget {
  const DeleteModal({super.key});

  @override
  Widget build(BuildContext context) {
    return QBlocProvider<DeleteModalBloc>(
      create: (context) => DeleteModalBloc(),
      child: ResponsiveLayout(
        mobile: (_) => const DeleteModalMobile(),
        tablet: (_) => const DeleteModalTablet(),
        desktop: (_) => const DeleteModalDesktop(),
      ),
    );
  }
}

