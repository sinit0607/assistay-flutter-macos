import 'package:flutter/widgets.dart';
import '../base_layout/base_layout.dart';
import '../../utils/responsive_layout.dart';
import 'mobile/nav_bar_mobile_scene.dart';
import 'tablet/nav_bar_tablet_scene.dart';
import 'desktop/nav_bar_desktop_scene.dart';

class NavBar extends Layout {
  final Widget body;
  const NavBar({super.key, required this.body});

  @override
  Widget buildBody(BuildContext context) {
    return ResponsiveLayout(
      mobile: (_) => NavBarMobileScene(body: body),
      tablet: (_) => NavBarTabletScene(body: body),
      desktop: (_) => NavBarDesktopScene(body: body),
    );
  }
}