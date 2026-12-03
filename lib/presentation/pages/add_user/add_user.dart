import 'package:flutter/widgets.dart';
import 'package:kuick_studio_export_flutter/presentation/utils/responsive_layout.dart';
import 'package:kuick_studio_export_flutter/state/pages/add_user/add_user_bloc.dart';
import 'package:qlib/qlib.dart';

import 'mobile/add_user_mobile.dart';
import 'tablet/add_user_tablet.dart';
import 'desktop/add_user_desktop.dart';

class AddUser extends StatelessWidget {
  const AddUser({super.key});

  @override
  Widget build(BuildContext context) {
    return QBlocProvider<AddUserBloc>(
      create: (context) => AddUserBloc(),
      child: ResponsiveLayout(
        mobile: (_) => const AddUserMobile(),
        tablet: (_) => const AddUserTablet(),
        desktop: (_) => const AddUserDesktop(),
      ),
    );
  }
}

