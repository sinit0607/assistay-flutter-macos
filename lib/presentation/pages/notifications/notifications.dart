import 'package:flutter/widgets.dart';
import 'package:kuick_studio_export_flutter/presentation/utils/responsive_layout.dart';
import 'package:kuick_studio_export_flutter/state/pages/notifications/notifications_bloc.dart';
import 'package:qlib/qlib.dart';

import 'mobile/notifications_mobile.dart';
import 'tablet/notifications_tablet.dart';
import 'desktop/notifications_desktop.dart';

class Notifications extends StatelessWidget {
  const Notifications({super.key});

  @override
  Widget build(BuildContext context) {
    return QBlocProvider<NotificationsBloc>(
      create: (context) => NotificationsBloc(),
      child: ResponsiveLayout(
        mobile: (_) => const NotificationsMobile(),
        tablet: (_) => const NotificationsTablet(),
        desktop: (_) => const NotificationsDesktop(),
      ),
    );
  }
}

