import 'package:flutter/widgets.dart';
import 'package:kuick_studio_export_flutter/presentation/utils/responsive_layout.dart';
import 'package:kuick_studio_export_flutter/state/components/shimmer/shimmer_bloc.dart';
import 'mobile/shimmer_mobile.dart';
import 'tablet/shimmer_tablet.dart';
import 'desktop/shimmer_desktop.dart';
import 'package:qlib/qlib.dart';

class Shimmer extends StatelessWidget {
  const Shimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return QBlocProvider<ShimmerBloc>(
      create: (context) => ShimmerBloc(),
      child: ResponsiveLayout(
        mobile: (_) => ShimmerMobile(),
        tablet: (_) => ShimmerTablet(),
        desktop: (_) => ShimmerDesktop(),
      ),
    );
  }
}

