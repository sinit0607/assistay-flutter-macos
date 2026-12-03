import 'package:flutter/widgets.dart';
import 'package:kuick_studio_export_flutter/presentation/utils/responsive_layout.dart';
import 'package:kuick_studio_export_flutter/state/elements/test/test_bloc.dart';
import 'mobile/test_mobile.dart';
import 'tablet/test_tablet.dart';
import 'desktop/test_desktop.dart';
import 'package:qlib/qlib.dart';

class Test extends StatelessWidget {
  const Test({super.key});

  @override
  Widget build(BuildContext context) {
    return QBlocProvider<TestBloc>(
      create: (context) => TestBloc(),
      child: ResponsiveLayout(
        mobile: (_) => TestMobile(),
        tablet: (_) => TestTablet(),
        desktop: (_) => TestDesktop(),
      ),
    );
  }
}

