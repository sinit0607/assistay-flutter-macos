import 'package:flutter/material.dart';
import 'q_snackbar_colors.dart';

class QSnackBarTypo {
  static String? fontFamily = "Inter-Regular";
  static FontStyle headerFontStyle = FontStyle.normal;
  static FontStyle NTypoFontStyle = FontStyle.normal;
  static FontStyle MTypoFontStyle = FontStyle.normal;
  static FontStyle SBTypoFontStyle = FontStyle.normal;
  static FontStyle BTypoFontStyle = FontStyle.normal;
  static FontStyle ITypoFontStyle = FontStyle.italic;

  static TextStyle typoNormalStyle12 = TextStyle(
    fontFamily: fontFamily,
    fontStyle: NTypoFontStyle,
    fontWeight: FontWeight.w400,
    fontSize: 12,
    color: QSnackBarColors.fixColor4,
  );

  /// 14
  static TextStyle frontStyle14(
    BuildContext context, {
    Color? color,
    FontWeight? fontWeight,
    FontStyle? fontStyle,
  }) {
    return TextStyle(
      fontFamily: 'Inter',
      inherit: true,
      color: color ?? Theme.of(context).colorScheme.onPrimary,
      fontWeight: fontWeight,
      fontSize: 14,
      fontStyle: fontStyle ?? FontStyle.normal,
    );
  }
}
