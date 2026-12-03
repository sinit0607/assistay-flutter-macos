import 'package:flutter/widgets.dart';
import 'package:kuick_studio_export_flutter/presentation/utils/responsive_layout.dart';
import 'package:kuick_studio_export_flutter/state/elements/pills_button/pills_button_bloc.dart';
import 'mobile/pills_button_mobile.dart';
import 'tablet/pills_button_tablet.dart';
import 'desktop/pills_button_desktop.dart';
import 'package:qlib/qlib.dart';

class PillsButton extends StatefulWidget {
  final String? pillsButton;

  const PillsButton({
    super.key,
    this.pillsButton,
  });

  @override
  State<PillsButton> createState() => _PillsButtonState();
}

class _PillsButtonState extends State<PillsButton> {
  late final PillsButtonBloc _bloc;

  @override
  void initState() {
    super.initState();
    _bloc = PillsButtonBloc(
      initialPillsButton: widget.pillsButton,
    );
  }

  @override
  void didUpdateWidget(covariant PillsButton oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.pillsButton != oldWidget.pillsButton) {
      _bloc.add(PillsButtonPillsButtonEvent(widget.pillsButton as dynamic));
    }
  }

  @override
  void dispose() {
    _bloc.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return QBlocProvider<PillsButtonBloc>.value(
      value: _bloc,
      child: ResponsiveLayout(
        mobile: (_) => PillsButtonMobile(),
        tablet: (_) => PillsButtonTablet(),
        desktop: (_) => PillsButtonDesktop(),
      ),
    );
  }
}

