import 'package:flutter/widgets.dart';
import 'package:kuick_studio_export_flutter/presentation/utils/responsive_layout.dart';
import 'package:kuick_studio_export_flutter/state/pages/tan_new_demo/tan_new_demo_bloc.dart';
import 'package:qlib/qlib.dart';

import 'mobile/tan_new_demo_mobile.dart';
import 'tablet/tan_new_demo_tablet.dart';
import 'desktop/tan_new_demo_desktop.dart';

class TanNewDemo extends StatelessWidget {
  const TanNewDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return QBlocProvider<TanNewDemoBloc>(
      create: (context) => TanNewDemoBloc(),
      child: ResponsiveLayout(
        mobile: (_) => const TanNewDemoMobile(),
        tablet: (_) => const TanNewDemoTablet(),
        desktop: (_) => const TanNewDemoDesktop(),
      ),
    );
  }
}

