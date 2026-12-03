import 'package:flutter/widgets.dart';
import 'package:kuick_studio_export_flutter/presentation/utils/responsive_layout.dart';
import 'package:kuick_studio_export_flutter/state/pages/log_in/log_in_bloc.dart';
import 'package:qlib/qlib.dart';

import 'mobile/log_in_mobile.dart';
import 'tablet/log_in_tablet.dart';
import 'desktop/log_in_desktop.dart';

class LogIn extends StatelessWidget {
  const LogIn({super.key});

  @override
  Widget build(BuildContext context) {
    return QBlocProvider<LogInBloc>(
      create: (context) => LogInBloc(),
      child: ResponsiveLayout(
        mobile: (_) => const LogInMobile(),
        tablet: (_) => const LogInTablet(),
        desktop: (_) => const LogInDesktop(),
      ),
    );
  }
}

