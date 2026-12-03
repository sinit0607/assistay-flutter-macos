import 'package:flutter/widgets.dart';
import 'package:kuick_studio_export_flutter/presentation/utils/responsive_layout.dart';
import 'package:kuick_studio_export_flutter/state/elements/accepted/accepted_bloc.dart';
import 'mobile/accepted_mobile.dart';
import 'tablet/accepted_tablet.dart';
import 'desktop/accepted_desktop.dart';
import 'package:qlib/qlib.dart';

class Accepted extends StatelessWidget {
  const Accepted({super.key});

  @override
  Widget build(BuildContext context) {
    return QBlocProvider<AcceptedBloc>(
      create: (context) => AcceptedBloc(),
      child: ResponsiveLayout(
        mobile: (_) => AcceptedMobile(),
        tablet: (_) => AcceptedTablet(),
        desktop: (_) => AcceptedDesktop(),
      ),
    );
  }
}

