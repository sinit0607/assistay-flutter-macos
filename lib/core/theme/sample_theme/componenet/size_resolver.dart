import 'package:flutter/material.dart';
import 'percentage.dart';
import 'number.dart';
import 'font_family.dart';

class AppSampleThemeSizes {
  static String h1(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    if (width >= 1920) return "30px";
    if (width >= 1024) return "28px";
    if (width >= 640) return "24px";
    return "32px";
  }

  static String h2(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    if (width >= 1920) return "24px";
    if (width >= 1024) return "24px";
    if (width >= 640) return "24px";
    return "24px";
  }

  static String h3(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    if (width >= 1920) return "16px";
    if (width >= 1024) return "16px";
    if (width >= 640) return "15px";
    return "18px";
  }

  static String h4(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    if (width >= 1920) return "18px";
    if (width >= 1024) return "18px";
    if (width >= 640) return "16px";
    return "16px";
  }

  static String h5(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    if (width >= 1920) return "24px";
    if (width >= 1024) return "22px";
    if (width >= 640) return "20px";
    return "14px";
  }

  static String h6(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    if (width >= 1920) return "10px";
    if (width >= 1024) return "10px";
    if (width >= 640) return "10px";
    return "12px";
  }

  static String p(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    if (width >= 1920) return "10px";
    if (width >= 1024) return "10px";
    if (width >= 640) return "10px";
    return "10px";
  }

  static String header(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    if (width >= 1920) return "10px";
    if (width >= 1024) return "10px";
    if (width >= 640) return "10px";
    return "20px";
  }

}

class SampleThemeSizeResolver {
  static final Map<String, String Function(BuildContext)> _sizes = {
    "H1": AppSampleThemeSizes.h1,
    "h1": AppSampleThemeSizes.h1,
    "H2": AppSampleThemeSizes.h2,
    "h2": AppSampleThemeSizes.h2,
    "H3": AppSampleThemeSizes.h3,
    "h3": AppSampleThemeSizes.h3,
    "H4": AppSampleThemeSizes.h4,
    "h4": AppSampleThemeSizes.h4,
    "H5": AppSampleThemeSizes.h5,
    "h5": AppSampleThemeSizes.h5,
    "H6": AppSampleThemeSizes.h6,
    "h6": AppSampleThemeSizes.h6,
    "P": AppSampleThemeSizes.p,
    "p": AppSampleThemeSizes.p,
    "Header": AppSampleThemeSizes.header,
    "header": AppSampleThemeSizes.header,
  };

  static String resolve(BuildContext context, String value) {
    if (_sizes.containsKey(value)) {
      return _sizes[value]!(context);
    }
    if (SampleThemePercentage.allSizes.containsKey(value)) {
      return SampleThemePercentage.resolve(context, value);
    }
    if (SampleThemeNumber.allSizes.containsKey(value)) {
      return SampleThemeNumber.resolve(context, value);
    }
    if (SampleThemeFontFamily.allSizes.containsKey(value)) {
      return SampleThemeFontFamily.resolve(context, value);
    }
    return value;
  }

  static Map<String, String Function(BuildContext)> get allSizes => {
    ..._sizes,
    ...SampleThemePercentage.allSizes,
    ...SampleThemeNumber.allSizes,
    ...SampleThemeFontFamily.allSizes,
  };
}
