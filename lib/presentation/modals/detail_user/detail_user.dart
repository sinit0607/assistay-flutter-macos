import 'package:flutter/widgets.dart';
import 'package:kuick_studio_export_flutter/presentation/utils/responsive_layout.dart';
import 'package:kuick_studio_export_flutter/state/modals/detail_user/detail_user_bloc.dart';
import 'package:qlib/qlib.dart';

import 'mobile/detail_user_mobile.dart';
import 'tablet/detail_user_tablet.dart';
import 'desktop/detail_user_desktop.dart';

class DetailUser extends StatelessWidget {
  const DetailUser({super.key});

  @override
  Widget build(BuildContext context) {
    return QBlocProvider<DetailUserBloc>(
      create: (context) => DetailUserBloc(),
      child: ResponsiveLayout(
        mobile: (_) => const DetailUserMobile(),
        tablet: (_) => const DetailUserTablet(),
        desktop: (_) => const DetailUserDesktop(),
      ),
    );
  }
}

