import 'package:flutter/widgets.dart';
import 'package:kuick_studio_export_flutter/presentation/utils/responsive_layout.dart';
import 'package:kuick_studio_export_flutter/state/elements/tertiary_button/tertiary_button_bloc.dart';
import 'mobile/tertiary_button_mobile.dart';
import 'tablet/tertiary_button_tablet.dart';
import 'desktop/tertiary_button_desktop.dart';
import 'package:qlib/qlib.dart';

class TertiaryButton extends StatefulWidget {
  final String? viewReqButton;

  const TertiaryButton({
    super.key,
    this.viewReqButton,
  });

  @override
  State<TertiaryButton> createState() => _TertiaryButtonState();
}

class _TertiaryButtonState extends State<TertiaryButton> {
  late final TertiaryButtonBloc _bloc;

  @override
  void initState() {
    super.initState();
    _bloc = TertiaryButtonBloc(
      initialViewReqButton: widget.viewReqButton,
    );
  }

  @override
  void didUpdateWidget(covariant TertiaryButton oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.viewReqButton != oldWidget.viewReqButton) {
      _bloc.add(TertiaryButtonViewReqButtonEvent(widget.viewReqButton as dynamic));
    }
  }

  @override
  void dispose() {
    _bloc.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return QBlocProvider<TertiaryButtonBloc>.value(
      value: _bloc,
      child: ResponsiveLayout(
        mobile: (_) => TertiaryButtonMobile(),
        tablet: (_) => TertiaryButtonTablet(),
        desktop: (_) => TertiaryButtonDesktop(),
      ),
    );
  }
}

