import 'package:flutter/widgets.dart';
import 'package:kuick_studio_export_flutter/presentation/utils/responsive_layout.dart';
import 'package:kuick_studio_export_flutter/state/components/request_card/request_card_bloc.dart';
import 'mobile/request_card_mobile.dart';
import 'tablet/request_card_tablet.dart';
import 'desktop/request_card_desktop.dart';
import 'package:qlib/qlib.dart';

class RequestCard extends StatelessWidget {
  const RequestCard({super.key});

  @override
  Widget build(BuildContext context) {
    return QBlocProvider<RequestCardBloc>(
      create: (context) => RequestCardBloc(),
      child: ResponsiveLayout(
        mobile: (_) => RequestCardMobile(),
        tablet: (_) => RequestCardTablet(),
        desktop: (_) => RequestCardDesktop(),
      ),
    );
  }
}

