import 'package:flutter/widgets.dart';
import 'package:kuick_studio_export_flutter/presentation/utils/responsive_layout.dart';
import 'package:kuick_studio_export_flutter/state/components/header/header_bloc.dart';
import 'mobile/header_mobile.dart';
import 'tablet/header_tablet.dart';
import 'desktop/header_desktop.dart';
import 'package:qlib/qlib.dart';

class Header extends StatelessWidget {
  const Header({super.key});

  @override
  Widget build(BuildContext context) {
    return QBlocProvider<HeaderBloc>(
      create: (context) => HeaderBloc(),
      child: ResponsiveLayout(
        mobile: (_) => HeaderMobile(),
        tablet: (_) => HeaderTablet(),
        desktop: (_) => HeaderDesktop(),
      ),
    );
  }
}

