import 'package:flutter/widgets.dart';
import 'package:kuick_studio_export_flutter/presentation/utils/responsive_layout.dart';
import 'package:kuick_studio_export_flutter/state/components/no_request/no_request_bloc.dart';
import 'mobile/no_request_mobile.dart';
import 'tablet/no_request_tablet.dart';
import 'desktop/no_request_desktop.dart';
import 'package:qlib/qlib.dart';

class NoRequest extends StatelessWidget {
  const NoRequest({super.key});

  @override
  Widget build(BuildContext context) {
    return QBlocProvider<NoRequestBloc>(
      create: (context) => NoRequestBloc(),
      child: ResponsiveLayout(
        mobile: (_) => NoRequestMobile(),
        tablet: (_) => NoRequestTablet(),
        desktop: (_) => NoRequestDesktop(),
      ),
    );
  }
}

