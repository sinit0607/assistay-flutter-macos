import 'package:flutter/widgets.dart';
import 'package:kuick_studio_export_flutter/presentation/utils/responsive_layout.dart';
import 'package:kuick_studio_export_flutter/state/elements/noti_pill/noti_pill_bloc.dart';
import 'mobile/noti_pill_mobile.dart';
import 'tablet/noti_pill_tablet.dart';
import 'desktop/noti_pill_desktop.dart';
import 'package:qlib/qlib.dart';

class NotiPill extends StatelessWidget {
  const NotiPill({super.key});

  @override
  Widget build(BuildContext context) {
    return QBlocProvider<NotiPillBloc>(
      create: (context) => NotiPillBloc(),
      child: ResponsiveLayout(
        mobile: (_) => NotiPillMobile(),
        tablet: (_) => NotiPillTablet(),
        desktop: (_) => NotiPillDesktop(),
      ),
    );
  }
}

