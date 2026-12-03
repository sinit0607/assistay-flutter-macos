import 'package:flutter/widgets.dart';
import 'package:kuick_studio_export_flutter/presentation/utils/responsive_layout.dart';
import 'package:kuick_studio_export_flutter/state/elements/primary_button/primary_button_bloc.dart';
import 'mobile/primary_button_mobile.dart';
import 'tablet/primary_button_tablet.dart';
import 'desktop/primary_button_desktop.dart';
import 'package:qlib/qlib.dart';

class PrimaryButton extends StatefulWidget {
  final String? primaryButtonName;

  const PrimaryButton({
    super.key,
    this.primaryButtonName,
  });

  @override
  State<PrimaryButton> createState() => _PrimaryButtonState();
}

class _PrimaryButtonState extends State<PrimaryButton> {
  late final PrimaryButtonBloc _bloc;

  @override
  void initState() {
    super.initState();
    _bloc = PrimaryButtonBloc(
      initialPrimaryButtonName: widget.primaryButtonName,
    );
  }

  @override
  void didUpdateWidget(covariant PrimaryButton oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.primaryButtonName != oldWidget.primaryButtonName) {
      _bloc.add(PrimaryButtonPrimaryButtonNameEvent(widget.primaryButtonName as dynamic));
    }
  }

  @override
  void dispose() {
    _bloc.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return QBlocProvider<PrimaryButtonBloc>.value(
      value: _bloc,
      child: ResponsiveLayout(
        mobile: (_) => PrimaryButtonMobile(),
        tablet: (_) => PrimaryButtonTablet(),
        desktop: (_) => PrimaryButtonDesktop(),
      ),
    );
  }
}

