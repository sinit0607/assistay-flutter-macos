import 'package:flutter/widgets.dart';
import 'package:kuick_studio_export_flutter/presentation/utils/responsive_layout.dart';
import 'package:kuick_studio_export_flutter/state/components/form_component/form_component_bloc.dart';
import 'mobile/form_component_mobile.dart';
import 'tablet/form_component_tablet.dart';
import 'desktop/form_component_desktop.dart';
import 'package:qlib/qlib.dart';

class FormComponent extends StatelessWidget {
  const FormComponent({super.key});

  @override
  Widget build(BuildContext context) {
    return QBlocProvider<FormComponentBloc>(
      create: (context) => FormComponentBloc(),
      child: ResponsiveLayout(
        mobile: (_) => FormComponentMobile(),
        tablet: (_) => FormComponentTablet(),
        desktop: (_) => FormComponentDesktop(),
      ),
    );
  }
}

