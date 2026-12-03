part of '../widgets/kuick_dropdown_button.dart';

class _ButtonStyleDataBase {
  const _ButtonStyleDataBase({
    required this.height,
    required this.width,
    required this.padding,
    required this.decoration,
    required this.foregroundDecoration,
    required this.elevation,
  });

  final double? height;
  final double? width;
  final EdgeInsetsGeometry? padding;
  final BoxDecoration? decoration;
  final BoxDecoration? foregroundDecoration;
  final int? elevation;
}

class ButtonStyleData extends _ButtonStyleDataBase {
  const ButtonStyleData({
    super.height,
    super.width,
    super.padding,
    super.decoration,
    super.foregroundDecoration,
    super.elevation,
    this.overlayColor,
  });

  final WidgetStateProperty<Color?>? overlayColor;

  ButtonStyleData copyWith({
    double? height,
    double? width,
    EdgeInsetsGeometry? padding,
    BoxDecoration? decoration,
    BoxDecoration? foregroundDecoration,
    int? elevation,
    WidgetStateProperty<Color?>? overlayColor,
  }) {
    return ButtonStyleData(
      height: height ?? this.height,
      width: width ?? this.width,
      padding: padding ?? this.padding,
      decoration: decoration ?? this.decoration,
      foregroundDecoration: foregroundDecoration ?? this.foregroundDecoration,
      elevation: elevation ?? this.elevation,
      overlayColor: overlayColor ?? this.overlayColor,
    );
  }
}

class FormFieldButtonStyleData extends _ButtonStyleDataBase {
  const FormFieldButtonStyleData({
    super.height,
    super.width,
    super.padding,
    super.decoration,
    super.foregroundDecoration,
    super.elevation,
  });

  FormFieldButtonStyleData copyWith({
    double? height,
    double? width,
    EdgeInsetsGeometry? padding,
    BoxDecoration? decoration,
    BoxDecoration? foregroundDecoration,
    int? elevation,
  }) {
    return FormFieldButtonStyleData(
      height: height ?? this.height,
      width: width ?? this.width,
      padding: padding ?? this.padding,
      decoration: decoration ?? this.decoration,
      foregroundDecoration: foregroundDecoration ?? this.foregroundDecoration,
      elevation: elevation ?? this.elevation,
    );
  }

  ButtonStyleData get _toButtonStyleData {
    return ButtonStyleData(
      height: height ?? height,
      width: width ?? width,
      padding: padding ?? padding,
      decoration: decoration ?? decoration,
      foregroundDecoration: foregroundDecoration ?? foregroundDecoration,
      elevation: elevation ?? elevation,
    );
  }
}

class IconStyleData {
  const IconStyleData({
    this.icon = const Icon(Icons.arrow_drop_down),
    this.iconDisabledColor,
    this.iconEnabledColor,
    this.iconSize = 24,
    this.openMenuIcon,
  });

  final Widget icon;
  final Color? iconDisabledColor;
  final Color? iconEnabledColor;
  final double iconSize;
  final Widget? openMenuIcon;

  IconStyleData copyWith({
    Widget? icon,
    Color? iconDisabledColor,
    Color? iconEnabledColor,
    double? iconSize,
    Widget? openMenuIcon,
  }) {
    return IconStyleData(
      icon: icon ?? this.icon,
      iconDisabledColor: iconDisabledColor ?? this.iconDisabledColor,
      iconEnabledColor: iconEnabledColor ?? this.iconEnabledColor,
      iconSize: iconSize ?? this.iconSize,
      openMenuIcon: openMenuIcon ?? this.openMenuIcon,
    );
  }
}
