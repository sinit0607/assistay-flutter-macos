import 'package:flutter/widgets.dart';
import 'package:kuick_studio_export_flutter/presentation/utils/responsive_layout.dart';
import 'package:kuick_studio_export_flutter/state/components/icon_card2/icon_card2_bloc.dart';
import 'mobile/icon_card2_mobile.dart';
import 'tablet/icon_card2_tablet.dart';
import 'desktop/icon_card2_desktop.dart';
import 'package:qlib/qlib.dart';

class IconCard2 extends StatelessWidget {
  const IconCard2({super.key});

  @override
  Widget build(BuildContext context) {
    return QBlocProvider<IconCard2Bloc>(
      create: (context) => IconCard2Bloc(),
      child: ResponsiveLayout(
        mobile: (_) => IconCard2Mobile(),
        tablet: (_) => IconCard2Tablet(),
        desktop: (_) => IconCard2Desktop(),
      ),
    );
  }
}

