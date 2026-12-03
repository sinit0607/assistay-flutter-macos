part of '../widgets/kuick_dropdown_button.dart';

class MenuItemStyleData {
  const MenuItemStyleData({
    this.padding,
    this.useDecorationHorizontalPadding = false,
    this.borderRadius,
    this.overlayColor,
    this.selectedMenuItemBuilder,
  });

  final EdgeInsetsGeometry? padding;
  final bool useDecorationHorizontalPadding;
  final BorderRadius? borderRadius;
  final WidgetStateProperty<Color?>? overlayColor;
  final SelectedMenuItemBuilder? selectedMenuItemBuilder;

  MenuItemStyleData copyWith({
    EdgeInsetsGeometry? padding,
    BorderRadius? borderRadius,
    WidgetStateProperty<Color?>? overlayColor,
    SelectedMenuItemBuilder? selectedMenuItemBuilder,
  }) {
    return MenuItemStyleData(
      padding: padding ?? this.padding,
      borderRadius: borderRadius ?? this.borderRadius,
      overlayColor: overlayColor ?? this.overlayColor,
      selectedMenuItemBuilder: selectedMenuItemBuilder ?? this.selectedMenuItemBuilder,
    );
  }
}
