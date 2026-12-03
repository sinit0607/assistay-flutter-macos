import 'package:flutter/widgets.dart';
import 'package:kuick_studio_export_flutter/presentation/utils/responsive_layout.dart';
import 'package:kuick_studio_export_flutter/state/pages/home_main/home_main_bloc.dart';
import 'package:qlib/qlib.dart';

import 'mobile/home_main_mobile.dart';
import 'tablet/home_main_tablet.dart';
import 'desktop/home_main_desktop.dart';

class HomeMain extends StatelessWidget {
  const HomeMain({super.key});

  @override
  Widget build(BuildContext context) {
    return QBlocProvider<HomeMainBloc>(
      create: (context) => HomeMainBloc(),
      child: ResponsiveLayout(
        mobile: (_) => const HomeMainMobile(),
        tablet: (_) => const HomeMainTablet(),
        desktop: (_) => const HomeMainDesktop(),
      ),
    );
  }
}

