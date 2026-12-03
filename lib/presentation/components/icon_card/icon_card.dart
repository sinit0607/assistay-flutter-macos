import 'package:flutter/widgets.dart';
import 'package:kuick_studio_export_flutter/presentation/utils/responsive_layout.dart';
import 'package:kuick_studio_export_flutter/state/components/icon_card/icon_card_bloc.dart';
import 'mobile/icon_card_mobile.dart';
import 'tablet/icon_card_tablet.dart';
import 'desktop/icon_card_desktop.dart';
import 'package:qlib/qlib.dart';

class IconCard extends StatelessWidget {
  const IconCard({super.key});

  @override
  Widget build(BuildContext context) {
    return QBlocProvider<IconCardBloc>(
      create: (context) => IconCardBloc(),
      child: ResponsiveLayout(
        mobile: (_) => IconCardMobile(),
        tablet: (_) => IconCardTablet(),
        desktop: (_) => IconCardDesktop(),
      ),
    );
  }
}

