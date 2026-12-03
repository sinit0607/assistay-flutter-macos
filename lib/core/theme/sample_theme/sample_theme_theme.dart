import 'package:qlib/qlib.dart';
import 'componenet/custom_color.dart';
import 'componenet/size_resolver.dart';
import 'componenet/percentage.dart';
import 'componenet/number.dart';
import 'componenet/font_family.dart';


class SampleThemeTheme {
  static final QThemeExtension lightTheme = QThemeExtension(
    extensionKey: 'sample_theme',
    customColors: SampleThemeColors.lightColors,
    customSizes: SampleThemeSizeResolver.allSizes,
    customPercentage: SampleThemePercentage.allSizes,
    customNumber: SampleThemeNumber.allSizes,
    customFontFamily: SampleThemeFontFamily.allSizes,
  );


  static final QThemeExtension darkTheme = QThemeExtension(
    extensionKey: 'sample_theme',
    customColors: SampleThemeColors.darkColors,
    customSizes: SampleThemeSizeResolver.allSizes,
    customPercentage: SampleThemePercentage.allSizes,
    customNumber: SampleThemeNumber.allSizes,
    customFontFamily: SampleThemeFontFamily.allSizes,
  );
}
