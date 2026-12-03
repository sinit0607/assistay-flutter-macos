import 'package:flutter/widgets.dart';
import 'package:kuick_studio_export_flutter/presentation/utils/responsive_layout.dart';
import 'package:kuick_studio_export_flutter/state/pages/edit_room/edit_room_bloc.dart';
import 'package:qlib/qlib.dart';

import 'mobile/edit_room_mobile.dart';
import 'tablet/edit_room_tablet.dart';
import 'desktop/edit_room_desktop.dart';

class EditRoom extends StatelessWidget {
  const EditRoom({super.key});

  @override
  Widget build(BuildContext context) {
    return QBlocProvider<EditRoomBloc>(
      create: (context) => EditRoomBloc(),
      child: ResponsiveLayout(
        mobile: (_) => const EditRoomMobile(),
        tablet: (_) => const EditRoomTablet(),
        desktop: (_) => const EditRoomDesktop(),
      ),
    );
  }
}

