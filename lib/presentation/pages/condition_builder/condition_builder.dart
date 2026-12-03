import 'package:flutter/widgets.dart';
import 'package:kuick_studio_export_flutter/presentation/utils/responsive_layout.dart';
import 'package:kuick_studio_export_flutter/state/pages/condition_builder/condition_builder_bloc.dart';
import 'package:qlib/qlib.dart';

import 'mobile/condition_builder_mobile.dart';
import 'tablet/condition_builder_tablet.dart';
import 'desktop/condition_builder_desktop.dart';

class ConditionBuilder extends StatelessWidget {
  const ConditionBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return QBlocProvider<ConditionBuilderBloc>(
      create: (context) => ConditionBuilderBloc(),
      child: ResponsiveLayout(
        mobile: (_) => const ConditionBuilderMobile(),
        tablet: (_) => const ConditionBuilderTablet(),
        desktop: (_) => const ConditionBuilderDesktop(),
      ),
    );
  }
}

