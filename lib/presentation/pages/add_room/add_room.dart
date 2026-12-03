import 'package:flutter/widgets.dart';
import 'package:kuick_studio_export_flutter/presentation/utils/responsive_layout.dart';
import 'package:kuick_studio_export_flutter/state/pages/add_room/add_room_bloc.dart';
import 'package:qlib/qlib.dart';

import 'mobile/add_room_mobile.dart';
import 'tablet/add_room_tablet.dart';
import 'desktop/add_room_desktop.dart';

class AddRoom extends StatelessWidget {
  const AddRoom({super.key});

  @override
  Widget build(BuildContext context) {
    return QBlocProvider<AddRoomBloc>(
      create: (context) => AddRoomBloc(),
      child: ResponsiveLayout(
        mobile: (_) => const AddRoomMobile(),
        tablet: (_) => const AddRoomTablet(),
        desktop: (_) => const AddRoomDesktop(),
      ),
    );
  }
}

