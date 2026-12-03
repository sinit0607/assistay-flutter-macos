import 'package:flutter/widgets.dart';
import 'package:kuick_studio_export_flutter/presentation/utils/responsive_layout.dart';
import 'package:kuick_studio_export_flutter/state/elements/secondary_button/secondary_button_bloc.dart';
import 'mobile/secondary_button_mobile.dart';
import 'tablet/secondary_button_tablet.dart';
import 'desktop/secondary_button_desktop.dart';
import 'package:qlib/qlib.dart';

class SecondaryButton extends StatelessWidget {
  const SecondaryButton({super.key});

  @override
  Widget build(BuildContext context) {
    return QBlocProvider<SecondaryButtonBloc>(
      create: (context) => SecondaryButtonBloc(),
      child: ResponsiveLayout(
        mobile: (_) => SecondaryButtonMobile(),
        tablet: (_) => SecondaryButtonTablet(),
        desktop: (_) => SecondaryButtonDesktop(),
      ),
    );
  }
}

