import 'package:flutter/widgets.dart';
import 'package:kuick_studio_export_flutter/presentation/utils/responsive_layout.dart';
import 'package:kuick_studio_export_flutter/state/pages/splash/splash_bloc.dart';
import 'package:qlib/qlib.dart';

import 'mobile/splash_mobile.dart';
import 'tablet/splash_tablet.dart';
import 'desktop/splash_desktop.dart';

class Splash extends StatelessWidget {
  const Splash({super.key});

  @override
  Widget build(BuildContext context) {
    return QBlocProvider<SplashBloc>(
      create: (context) => SplashBloc(),
      child: ResponsiveLayout(
        mobile: (_) => const SplashMobile(),
        tablet: (_) => const SplashTablet(),
        desktop: (_) => const SplashDesktop(),
      ),
    );
  }
}

