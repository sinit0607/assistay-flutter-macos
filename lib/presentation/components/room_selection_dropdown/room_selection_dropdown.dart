import 'package:flutter/widgets.dart';
import 'package:kuick_studio_export_flutter/presentation/utils/responsive_layout.dart';
import 'package:kuick_studio_export_flutter/state/components/room_selection_dropdown/room_selection_dropdown_bloc.dart';
import 'mobile/room_selection_dropdown_mobile.dart';
import 'tablet/room_selection_dropdown_tablet.dart';
import 'desktop/room_selection_dropdown_desktop.dart';
import 'package:qlib/qlib.dart';

class RoomSelectionDropdown extends StatelessWidget {
  const RoomSelectionDropdown({super.key});

  @override
  Widget build(BuildContext context) {
    return QBlocProvider<RoomSelectionDropdownBloc>(
      create: (context) => RoomSelectionDropdownBloc(),
      child: ResponsiveLayout(
        mobile: (_) => RoomSelectionDropdownMobile(),
        tablet: (_) => RoomSelectionDropdownTablet(),
        desktop: (_) => RoomSelectionDropdownDesktop(),
      ),
    );
  }
}

