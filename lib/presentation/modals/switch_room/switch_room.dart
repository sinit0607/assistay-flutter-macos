import 'package:flutter/widgets.dart';
import 'package:kuick_studio_export_flutter/presentation/utils/responsive_layout.dart';
import 'package:kuick_studio_export_flutter/state/modals/switch_room/switch_room_bloc.dart';
import 'package:qlib/qlib.dart';

import 'mobile/switch_room_mobile.dart';
import 'tablet/switch_room_tablet.dart';
import 'desktop/switch_room_desktop.dart';

class SwitchRoom extends StatelessWidget {
  const SwitchRoom({super.key});

  @override
  Widget build(BuildContext context) {
    return QBlocProvider<SwitchRoomBloc>(
      create: (context) => SwitchRoomBloc(),
      child: ResponsiveLayout(
        mobile: (_) => const SwitchRoomMobile(),
        tablet: (_) => const SwitchRoomTablet(),
        desktop: (_) => const SwitchRoomDesktop(),
      ),
    );
  }
}

