import 'package:flutter/widgets.dart';
import 'package:kuick_studio_export_flutter/presentation/utils/responsive_layout.dart';
import 'package:kuick_studio_export_flutter/state/pages/room_list/room_list_bloc.dart';
import 'package:qlib/qlib.dart';

import 'mobile/room_list_mobile.dart';
import 'tablet/room_list_tablet.dart';
import 'desktop/room_list_desktop.dart';

class RoomList extends StatelessWidget {
  const RoomList({super.key});

  @override
  Widget build(BuildContext context) {
    return QBlocProvider<RoomListBloc>(
      create: (context) => RoomListBloc(),
      child: ResponsiveLayout(
        mobile: (_) => const RoomListMobile(),
        tablet: (_) => const RoomListTablet(),
        desktop: (_) => const RoomListDesktop(),
      ),
    );
  }
}

