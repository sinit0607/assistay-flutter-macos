import 'package:flutter/widgets.dart';
import 'package:kuick_studio_export_flutter/presentation/utils/responsive_layout.dart';
import 'package:kuick_studio_export_flutter/state/components/toast/toast_bloc.dart';
import 'mobile/toast_mobile.dart';
import 'tablet/toast_tablet.dart';
import 'desktop/toast_desktop.dart';
import 'package:qlib/qlib.dart';

class Toast extends StatelessWidget {
  const Toast({super.key});

  @override
  Widget build(BuildContext context) {
    return QBlocProvider<ToastBloc>(
      create: (context) => ToastBloc(),
      child: ResponsiveLayout(
        mobile: (_) => ToastMobile(),
        tablet: (_) => ToastTablet(),
        desktop: (_) => ToastDesktop(),
      ),
    );
  }
}

