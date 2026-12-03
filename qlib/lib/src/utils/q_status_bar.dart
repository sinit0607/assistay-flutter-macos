import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'q_widget_utils.dart';
import 'q_web_window/q_web_window.dart';

class QStatusBar {
  static Future<void> setStatusBar({
    required bool hidden,
    String? bgColor,
    String? navBarColor,
    required bool edgeToEdge,
    required bool translucent,
    String? contentStyle,
    String? navBarStyle,
    required bool hideHomeIndicator,
    String? themeColorMeta,
  }) async {
    if (hidden || hideHomeIndicator || !edgeToEdge) {
      List<SystemUiOverlay> overlays = [];
      if (!hidden) overlays.add(SystemUiOverlay.top);
      if (!hideHomeIndicator) overlays.add(SystemUiOverlay.bottom);

      await SystemChrome.setEnabledSystemUIMode(
        SystemUiMode.manual,
        overlays: overlays,
      );
    } else if (edgeToEdge) {
      await SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
    }

    final parsedBgColor = getColor(bgColor);
    final parsedNavBarColor = getColor(navBarColor);

    Brightness parseBrightness(String? style) {
      if (style?.toLowerCase().contains('dark') == true) return Brightness.dark;
      return Brightness.light;
    }

    final overlayStyle = SystemUiOverlayStyle(
      statusBarColor: translucent ? Colors.transparent : parsedBgColor,
      statusBarIconBrightness: parseBrightness(contentStyle),
      statusBarBrightness: parseBrightness(contentStyle), // For iOS
      systemNavigationBarColor: parsedNavBarColor,
      systemNavigationBarIconBrightness: parseBrightness(navBarStyle),
      systemNavigationBarDividerColor: parsedNavBarColor,
    );

    SystemChrome.setSystemUIOverlayStyle(overlayStyle);
    
    if (themeColorMeta != null && themeColorMeta.isNotEmpty) {
      final colorVal = getColor(themeColorMeta);
      if (colorVal != null) {
        SystemChrome.setApplicationSwitcherDescription(
          ApplicationSwitcherDescription(
            primaryColor: colorVal.value,
          ),
        );
      }
      setWebThemeColorMeta(themeColorMeta);
    }
  }
}
