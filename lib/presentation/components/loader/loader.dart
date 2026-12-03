import 'package:flutter/widgets.dart';
import 'package:kuick_studio_export_flutter/presentation/utils/responsive_layout.dart';
import 'package:kuick_studio_export_flutter/state/components/loader/loader_bloc.dart';
import 'mobile/loader_mobile.dart';
import 'tablet/loader_tablet.dart';
import 'desktop/loader_desktop.dart';
import 'package:qlib/qlib.dart';

class Loader extends StatelessWidget {
  const Loader({super.key});

  @override
  Widget build(BuildContext context) {
    return QBlocProvider<LoaderBloc>(
      create: (context) => LoaderBloc(),
      child: ResponsiveLayout(
        mobile: (_) => LoaderMobile(),
        tablet: (_) => LoaderTablet(),
        desktop: (_) => LoaderDesktop(),
      ),
    );
  }
}

