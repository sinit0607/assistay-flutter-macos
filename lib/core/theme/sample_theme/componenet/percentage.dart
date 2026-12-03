import 'package:flutter/material.dart';

class AppSampleThemePercentage {
  static String gridCol5(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    if (width >= 1920) return "41.66%";
    if (width >= 1024) return "41.66%";
    if (width >= 640) return "100%";
    return "100%";
  }

  static String gridCol6(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    if (width >= 1920) return "50%";
    if (width >= 1024) return "50%";
    if (width >= 640) return "100%";
    return "100%";
  }

  static String gridCol7(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    if (width >= 1920) return "58.33%";
    if (width >= 1024) return "58.33%";
    if (width >= 640) return "100%";
    return "100%";
  }

  static String gridCol1(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    if (width >= 1920) return "8.33%";
    if (width >= 1024) return "8.33%";
    if (width >= 640) return "50%";
    return "100%";
  }

  static String gridCol10(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    if (width >= 1920) return "83.33%";
    if (width >= 1024) return "83.33%";
    if (width >= 640) return "100%";
    return "100%";
  }

  static String gridCol2(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    if (width >= 1920) return "16.66%";
    if (width >= 1024) return "16.66%";
    if (width >= 640) return "50%";
    return "100%";
  }

  static String gridCol9(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    if (width >= 1920) return "75%";
    if (width >= 1024) return "75%";
    if (width >= 640) return "100%";
    return "100%";
  }

  static String gridCol3(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    if (width >= 1920) return "25%";
    if (width >= 1024) return "25%";
    if (width >= 640) return "50%";
    return "100%";
  }

  static String gridCol8(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    if (width >= 1920) return "66.66%";
    if (width >= 1024) return "66.66%";
    if (width >= 640) return "100%";
    return "100%";
  }

  static String gridCol4(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    if (width >= 1920) return "33.33%";
    if (width >= 1024) return "33.33%";
    if (width >= 640) return "50%";
    return "100%";
  }

  static String gridGapSm(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    if (width >= 1920) return "2%";
    if (width >= 1024) return "2%";
    if (width >= 640) return "3%";
    return "4%";
  }

  static String gridGapMd(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    if (width >= 1920) return "3%";
    if (width >= 1024) return "3%";
    if (width >= 640) return "4%";
    return "5%";
  }

  static String gridCol12(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    if (width >= 1920) return "100%";
    if (width >= 1024) return "100%";
    if (width >= 640) return "100%";
    return "100%";
  }

  static String gridGapLg(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    if (width >= 1920) return "4%";
    if (width >= 1024) return "4%";
    if (width >= 640) return "5%";
    return "6%";
  }

  static String gridCol11(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    if (width >= 1920) return "91.66%";
    if (width >= 1024) return "91.66%";
    if (width >= 640) return "100%";
    return "100%";
  }

}

class SampleThemePercentage {
  static final Map<String, String Function(BuildContext)> _sizes = {
    "gridCol5": AppSampleThemePercentage.gridCol5,
    "grid-col-5": AppSampleThemePercentage.gridCol5,
    "gridCol6": AppSampleThemePercentage.gridCol6,
    "grid-col-6": AppSampleThemePercentage.gridCol6,
    "gridCol7": AppSampleThemePercentage.gridCol7,
    "grid-col-7": AppSampleThemePercentage.gridCol7,
    "gridCol1": AppSampleThemePercentage.gridCol1,
    "grid-col-1": AppSampleThemePercentage.gridCol1,
    "gridCol10": AppSampleThemePercentage.gridCol10,
    "grid-col-10": AppSampleThemePercentage.gridCol10,
    "gridCol2": AppSampleThemePercentage.gridCol2,
    "grid-col-2": AppSampleThemePercentage.gridCol2,
    "gridCol9": AppSampleThemePercentage.gridCol9,
    "grid-col-9": AppSampleThemePercentage.gridCol9,
    "gridCol3": AppSampleThemePercentage.gridCol3,
    "grid-col-3": AppSampleThemePercentage.gridCol3,
    "gridCol8": AppSampleThemePercentage.gridCol8,
    "grid-col-8": AppSampleThemePercentage.gridCol8,
    "gridCol4": AppSampleThemePercentage.gridCol4,
    "grid-col-4": AppSampleThemePercentage.gridCol4,
    "gridGapSm": AppSampleThemePercentage.gridGapSm,
    "grid-gap-sm": AppSampleThemePercentage.gridGapSm,
    "gridGapMd": AppSampleThemePercentage.gridGapMd,
    "grid-gap-md": AppSampleThemePercentage.gridGapMd,
    "gridCol12": AppSampleThemePercentage.gridCol12,
    "grid-col-12": AppSampleThemePercentage.gridCol12,
    "gridGapLg": AppSampleThemePercentage.gridGapLg,
    "grid-gap-lg": AppSampleThemePercentage.gridGapLg,
    "gridCol11": AppSampleThemePercentage.gridCol11,
    "grid-col-11": AppSampleThemePercentage.gridCol11,
  };

  static String resolve(BuildContext context, String value) {
    if (_sizes.containsKey(value)) {
      return _sizes[value]!(context);
    }
    return value;
  }

  static Map<String, String Function(BuildContext)> get allSizes => _sizes;
}
