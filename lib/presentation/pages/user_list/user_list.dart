import 'package:flutter/widgets.dart';
import 'package:kuick_studio_export_flutter/presentation/utils/responsive_layout.dart';
import 'package:kuick_studio_export_flutter/state/pages/user_list/user_list_bloc.dart';
import 'package:qlib/qlib.dart';

import 'mobile/user_list_mobile.dart';
import 'tablet/user_list_tablet.dart';
import 'desktop/user_list_desktop.dart';

class UserList extends StatelessWidget {
  const UserList({super.key});

  @override
  Widget build(BuildContext context) {
    return QBlocProvider<UserListBloc>(
      create: (context) => UserListBloc(),
      child: ResponsiveLayout(
        mobile: (_) => const UserListMobile(),
        tablet: (_) => const UserListTablet(),
        desktop: (_) => const UserListDesktop(),
      ),
    );
  }
}

