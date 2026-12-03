import 'package:flutter/widgets.dart';
import 'package:kuick_studio_export_flutter/presentation/utils/responsive_layout.dart';
import 'package:kuick_studio_export_flutter/state/pages/edit_user/edit_user_bloc.dart';
import 'package:qlib/qlib.dart';

import 'mobile/edit_user_mobile.dart';
import 'tablet/edit_user_tablet.dart';
import 'desktop/edit_user_desktop.dart';

class EditUser extends StatelessWidget {
  const EditUser({super.key});

  @override
  Widget build(BuildContext context) {
    return QBlocProvider<EditUserBloc>(
      create: (context) => EditUserBloc(),
      child: ResponsiveLayout(
        mobile: (_) => const EditUserMobile(),
        tablet: (_) => const EditUserTablet(),
        desktop: (_) => const EditUserDesktop(),
      ),
    );
  }
}

