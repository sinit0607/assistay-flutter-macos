import 'package:flutter/widgets.dart';
import 'package:kuick_studio_export_flutter/presentation/utils/responsive_layout.dart';
import 'package:kuick_studio_export_flutter/state/elements/cancel_outline_button/cancel_outline_button_bloc.dart';
import 'mobile/cancel_outline_button_mobile.dart';
import 'tablet/cancel_outline_button_tablet.dart';
import 'desktop/cancel_outline_button_desktop.dart';
import 'package:qlib/qlib.dart';

class CancelOutlineButton extends StatelessWidget {
  const CancelOutlineButton({super.key});

  @override
  Widget build(BuildContext context) {
    return QBlocProvider<CancelOutlineButtonBloc>(
      create: (context) => CancelOutlineButtonBloc(),
      child: ResponsiveLayout(
        mobile: (_) => CancelOutlineButtonMobile(),
        tablet: (_) => CancelOutlineButtonTablet(),
        desktop: (_) => CancelOutlineButtonDesktop(),
      ),
    );
  }
}

