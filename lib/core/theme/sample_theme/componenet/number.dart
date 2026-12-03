import 'package:flutter/material.dart';

class AppSampleThemeNumber {
  static String untitled(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    if (width >= 1920) return "1";
    if (width >= 1024) return "1";
    if (width >= 640) return "1";
    return "1";
  }

}

class SampleThemeNumber {
  static final Map<String, String Function(BuildContext)> _sizes = {
    "untitled": AppSampleThemeNumber.untitled,
    "Untitled": AppSampleThemeNumber.untitled,
  };

  static String resolve(BuildContext context, String value) {
    if (_sizes.containsKey(value)) {
      return _sizes[value]!(context);
    }
    return value;
  }

  static Map<String, String Function(BuildContext)> get allSizes => _sizes;
}
