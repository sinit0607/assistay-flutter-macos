import 'package:flutter/widgets.dart';
import 'package:kuick_studio_export_flutter/presentation/utils/responsive_layout.dart';
import 'package:kuick_studio_export_flutter/state/components/no_notification/no_notification_bloc.dart';
import 'mobile/no_notification_mobile.dart';
import 'tablet/no_notification_tablet.dart';
import 'desktop/no_notification_desktop.dart';
import 'package:qlib/qlib.dart';

class NoNotification extends StatelessWidget {
  const NoNotification({super.key});

  @override
  Widget build(BuildContext context) {
    return QBlocProvider<NoNotificationBloc>(
      create: (context) => NoNotificationBloc(),
      child: ResponsiveLayout(
        mobile: (_) => NoNotificationMobile(),
        tablet: (_) => NoNotificationTablet(),
        desktop: (_) => NoNotificationDesktop(),
      ),
    );
  }
}

