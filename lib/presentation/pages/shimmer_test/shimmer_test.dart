import 'package:flutter/widgets.dart';
import 'package:kuick_studio_export_flutter/presentation/utils/responsive_layout.dart';
import 'package:kuick_studio_export_flutter/state/pages/shimmer_test/shimmer_test_bloc.dart';
import 'package:qlib/qlib.dart';

import 'mobile/shimmer_test_mobile.dart';
import 'tablet/shimmer_test_tablet.dart';
import 'desktop/shimmer_test_desktop.dart';

class ShimmerTest extends StatelessWidget {
  const ShimmerTest({super.key});

  @override
  Widget build(BuildContext context) {
    return QBlocProvider<ShimmerTestBloc>(
      create: (context) => ShimmerTestBloc(),
      child: ResponsiveLayout(
        mobile: (_) => const ShimmerTestMobile(),
        tablet: (_) => const ShimmerTestTablet(),
        desktop: (_) => const ShimmerTestDesktop(),
      ),
    );
  }
}

