import 'package:flutter/widgets.dart';
import 'package:kuick_studio_export_flutter/presentation/utils/responsive_layout.dart';
import 'package:kuick_studio_export_flutter/state/pages/servives_list/servives_list_bloc.dart';
import 'package:qlib/qlib.dart';

import 'mobile/servives_list_mobile.dart';
import 'tablet/servives_list_tablet.dart';
import 'desktop/servives_list_desktop.dart';

class ServivesList extends StatelessWidget {
  const ServivesList({super.key});

  @override
  Widget build(BuildContext context) {
    return QBlocProvider<ServivesListBloc>(
      create: (context) => ServivesListBloc(),
      child: ResponsiveLayout(
        mobile: (_) => const ServivesListMobile(),
        tablet: (_) => const ServivesListTablet(),
        desktop: (_) => const ServivesListDesktop(),
      ),
    );
  }
}

