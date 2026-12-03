import 'package:flutter/widgets.dart';
import '../base_layout/base_layout.dart';
import '../../utils/responsive_layout.dart';
import 'mobile/inner_nav_mobile_scene.dart';
import 'tablet/inner_nav_tablet_scene.dart';
import 'desktop/inner_nav_desktop_scene.dart';

class InnerNav extends Layout {
  final Widget body;
  const InnerNav({super.key, required this.body});

  @override
  Widget buildBody(BuildContext context) {
    return ResponsiveLayout(
      mobile: (_) => InnerNavMobileScene(body: body),
      tablet: (_) => InnerNavTabletScene(body: body),
      desktop: (_) => InnerNavDesktopScene(body: body),
    );
  }
}