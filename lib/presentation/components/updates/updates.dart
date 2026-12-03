import 'package:flutter/widgets.dart';
import 'package:kuick_studio_export_flutter/presentation/utils/responsive_layout.dart';
import 'package:kuick_studio_export_flutter/state/components/updates/updates_bloc.dart';
import 'mobile/updates_mobile.dart';
import 'tablet/updates_tablet.dart';
import 'desktop/updates_desktop.dart';
import 'package:qlib/qlib.dart';

class Updates extends StatelessWidget {
  const Updates({super.key});

  @override
  Widget build(BuildContext context) {
    return QBlocProvider<UpdatesBloc>(
      create: (context) => UpdatesBloc(),
      child: ResponsiveLayout(
        mobile: (_) => UpdatesMobile(),
        tablet: (_) => UpdatesTablet(),
        desktop: (_) => UpdatesDesktop(),
      ),
    );
  }
}

