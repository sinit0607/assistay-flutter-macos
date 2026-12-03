import 'package:flutter/widgets.dart';
import 'package:kuick_studio_export_flutter/presentation/utils/responsive_layout.dart';
import 'package:kuick_studio_export_flutter/state/components/cancel_step/cancel_step_bloc.dart';
import 'mobile/cancel_step_mobile.dart';
import 'tablet/cancel_step_tablet.dart';
import 'desktop/cancel_step_desktop.dart';
import 'package:qlib/qlib.dart';

class CancelStep extends StatelessWidget {
  const CancelStep({super.key});

  @override
  Widget build(BuildContext context) {
    return QBlocProvider<CancelStepBloc>(
      create: (context) => CancelStepBloc(),
      child: ResponsiveLayout(
        mobile: (_) => CancelStepMobile(),
        tablet: (_) => CancelStepTablet(),
        desktop: (_) => CancelStepDesktop(),
      ),
    );
  }
}

