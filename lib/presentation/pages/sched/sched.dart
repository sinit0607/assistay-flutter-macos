import 'package:flutter/widgets.dart';
import 'package:kuick_studio_export_flutter/presentation/utils/responsive_layout.dart';
import 'package:kuick_studio_export_flutter/state/pages/sched/sched_bloc.dart';
import 'package:qlib/qlib.dart';

import 'mobile/sched_mobile.dart';
import 'tablet/sched_tablet.dart';
import 'desktop/sched_desktop.dart';

class Sched extends StatelessWidget {
  const Sched({super.key});

  @override
  Widget build(BuildContext context) {
    return QBlocProvider<SchedBloc>(
      create: (context) => SchedBloc(),
      child: ResponsiveLayout(
        mobile: (_) => const SchedMobile(),
        tablet: (_) => const SchedTablet(),
        desktop: (_) => const SchedDesktop(),
      ),
    );
  }
}

