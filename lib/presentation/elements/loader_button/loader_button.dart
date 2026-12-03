import 'package:flutter/widgets.dart';
import 'package:kuick_studio_export_flutter/presentation/utils/responsive_layout.dart';
import 'package:kuick_studio_export_flutter/state/elements/loader_button/loader_button_bloc.dart';
import 'mobile/loader_button_mobile.dart';
import 'tablet/loader_button_tablet.dart';
import 'desktop/loader_button_desktop.dart';
import 'package:qlib/qlib.dart';

class LoaderButton extends StatelessWidget {
  const LoaderButton({super.key});

  @override
  Widget build(BuildContext context) {
    return QBlocProvider<LoaderButtonBloc>(
      create: (context) => LoaderButtonBloc(),
      child: ResponsiveLayout(
        mobile: (_) => LoaderButtonMobile(),
        tablet: (_) => LoaderButtonTablet(),
        desktop: (_) => LoaderButtonDesktop(),
      ),
    );
  }
}

