import 'package:flutter/widgets.dart';
import 'package:kuick_studio_export_flutter/presentation/utils/responsive_layout.dart';
import 'package:kuick_studio_export_flutter/state/elements/outline_button/outline_button_bloc.dart';
import 'mobile/outline_button_mobile.dart';
import 'tablet/outline_button_tablet.dart';
import 'desktop/outline_button_desktop.dart';
import 'package:qlib/qlib.dart';

class OutlineButton extends StatefulWidget {
  final String? cancelRequest;

  const OutlineButton({
    super.key,
    this.cancelRequest,
  });

  @override
  State<OutlineButton> createState() => _OutlineButtonState();
}

class _OutlineButtonState extends State<OutlineButton> {
  late final OutlineButtonBloc _bloc;

  @override
  void initState() {
    super.initState();
    _bloc = OutlineButtonBloc(
      initialCancelRequest: widget.cancelRequest,
    );
  }

  @override
  void didUpdateWidget(covariant OutlineButton oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.cancelRequest != oldWidget.cancelRequest) {
      _bloc.add(OutlineButtonCancelRequestEvent(widget.cancelRequest as dynamic));
    }
  }

  @override
  void dispose() {
    _bloc.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return QBlocProvider<OutlineButtonBloc>.value(
      value: _bloc,
      child: ResponsiveLayout(
        mobile: (_) => OutlineButtonMobile(),
        tablet: (_) => OutlineButtonTablet(),
        desktop: (_) => OutlineButtonDesktop(),
      ),
    );
  }
}

