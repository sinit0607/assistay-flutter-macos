import 'package:flutter/material.dart';

class AppSampleThemeFontFamily {
  static String secondary(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    if (width >= 1920) return "Roboto";
    if (width >= 1024) return "Roboto";
    if (width >= 640) return "Roboto";
    return "Roboto";
  }

  static String primary(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    if (width >= 1920) return "Inter";
    if (width >= 1024) return "Inter";
    if (width >= 640) return "Inter";
    return "Inter";
  }

}

class SampleThemeFontFamily {
  static final Map<String, String Function(BuildContext)> _sizes = {
    "secondary": AppSampleThemeFontFamily.secondary,
    "Secondary": AppSampleThemeFontFamily.secondary,
    "primary": AppSampleThemeFontFamily.primary,
    "Primary": AppSampleThemeFontFamily.primary,
  };

  static String resolve(BuildContext context, String value) {
    if (_sizes.containsKey(value)) {
      return _sizes[value]!(context);
    }
    return value;
  }

  static Map<String, String Function(BuildContext)> get allSizes => _sizes;
}
