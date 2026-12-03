import 'package:flutter/widgets.dart';
import 'package:kuick_studio_export_flutter/presentation/utils/responsive_layout.dart';
import 'package:kuick_studio_export_flutter/state/components/switcher/switcher_bloc.dart';
import 'mobile/switcher_mobile.dart';
import 'tablet/switcher_tablet.dart';
import 'desktop/switcher_desktop.dart';
import 'package:qlib/qlib.dart';

class Switcher extends StatelessWidget {
  const Switcher({super.key});

  @override
  Widget build(BuildContext context) {
    return QBlocProvider<SwitcherBloc>(
      create: (context) => SwitcherBloc(),
      child: ResponsiveLayout(
        mobile: (_) => SwitcherMobile(),
        tablet: (_) => SwitcherTablet(),
        desktop: (_) => SwitcherDesktop(),
      ),
    );
  }
}

