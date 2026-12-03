import 'package:flutter/widgets.dart';
import 'package:kuick_studio_export_flutter/presentation/utils/responsive_layout.dart';
import 'package:kuick_studio_export_flutter/state/components/loading_with_dots/loading_with_dots_bloc.dart';
import 'mobile/loading_with_dots_mobile.dart';
import 'tablet/loading_with_dots_tablet.dart';
import 'desktop/loading_with_dots_desktop.dart';
import 'package:qlib/qlib.dart';

class LoadingWithDots extends StatelessWidget {
  const LoadingWithDots({super.key});

  @override
  Widget build(BuildContext context) {
    return QBlocProvider<LoadingWithDotsBloc>(
      create: (context) => LoadingWithDotsBloc(),
      child: ResponsiveLayout(
        mobile: (_) => LoadingWithDotsMobile(),
        tablet: (_) => LoadingWithDotsTablet(),
        desktop: (_) => LoadingWithDotsDesktop(),
      ),
    );
  }
}

