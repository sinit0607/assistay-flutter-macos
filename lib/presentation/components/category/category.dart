import 'package:flutter/widgets.dart';
import 'package:kuick_studio_export_flutter/presentation/utils/responsive_layout.dart';
import 'package:kuick_studio_export_flutter/state/components/category/category_bloc.dart';
import 'mobile/category_mobile.dart';
import 'tablet/category_tablet.dart';
import 'desktop/category_desktop.dart';
import 'package:qlib/qlib.dart';

class Category extends StatelessWidget {
  const Category({super.key});

  @override
  Widget build(BuildContext context) {
    return QBlocProvider<CategoryBloc>(
      create: (context) => CategoryBloc(),
      child: ResponsiveLayout(
        mobile: (_) => CategoryMobile(),
        tablet: (_) => CategoryTablet(),
        desktop: (_) => CategoryDesktop(),
      ),
    );
  }
}

