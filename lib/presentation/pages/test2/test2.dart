import 'package:flutter/widgets.dart';
import 'package:kuick_studio_export_flutter/presentation/utils/responsive_layout.dart';
import 'package:kuick_studio_export_flutter/state/pages/test2/test2_bloc.dart';
import 'package:qlib/qlib.dart';

import 'mobile/test2_mobile.dart';
import 'tablet/test2_tablet.dart';
import 'desktop/test2_desktop.dart';

class Test2 extends StatelessWidget {
  const Test2({super.key});

  @override
  Widget build(BuildContext context) {
    return QBlocProvider<Test2Bloc>(
      create: (context) => Test2Bloc(),
      child: ResponsiveLayout(
        mobile: (_) => const Test2Mobile(),
        tablet: (_) => const Test2Tablet(),
        desktop: (_) => const Test2Desktop(),
      ),
    );
  }
}

