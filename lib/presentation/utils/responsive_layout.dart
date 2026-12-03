import 'package:flutter/widgets.dart';

class ResponsiveLayout extends StatelessWidget {
  static const double mobileBreakpoint = 600;
  static const double tabletBreakpoint = 1024;

  final WidgetBuilder mobile;
  final WidgetBuilder tablet;
  final WidgetBuilder desktop;

  const ResponsiveLayout({
    super.key,
    required this.mobile,
    required this.tablet,
    required this.desktop,
  });

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    if (width < mobileBreakpoint) {
      return mobile(context);
    } else if (width < tabletBreakpoint) {
      return tablet(context);
    } else {
      return desktop(context);
    }
  }
}
