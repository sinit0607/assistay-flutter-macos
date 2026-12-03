part of '../widgets/kuick_dropdown_button.dart';

class DropdownStyleData {
  const DropdownStyleData({
    this.maxHeight,
    this.width,
    this.padding,
    this.scrollPadding,
    this.decoration,
    this.elevation = 8,
    this.direction = DropdownDirection.textDirection,
    this.offset = Offset.zero,
    this.isOverButton = false,
    this.useSafeArea = true,
    @Deprecated('Use useRootNavigator instead.') this.isFullScreen,
    this.useRootNavigator = true,
    this.scrollbarTheme,
    this.openInterval = const Interval(0.25, 0.5),
    this.dropdownBuilder,
  });

  final double? maxHeight;
  final double? width;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? scrollPadding;
  final BoxDecoration? decoration;
  final int elevation;
  final DropdownDirection direction;
  final Offset offset;
  final bool isOverButton;
  final bool useSafeArea;
  @Deprecated('Use useRootNavigator instead.')
  final bool? isFullScreen;
  final bool useRootNavigator;
  final ScrollbarThemeData? scrollbarTheme;
  final Interval openInterval;
  final DropdownBuilder? dropdownBuilder;

  DropdownStyleData copyWith({
    double? maxHeight,
    double? width,
    EdgeInsetsGeometry? padding,
    EdgeInsetsGeometry? scrollPadding,
    BoxDecoration? decoration,
    int? elevation,
    DropdownDirection? direction,
    Offset? offset,
    bool? isOverButton,
    bool? useSafeArea,
    bool? isFullScreen,
    bool? useRootNavigator,
    ScrollbarThemeData? scrollbarTheme,
    Interval? openInterval,
    DropdownBuilder? dropdownBuilder,
  }) {
    return DropdownStyleData(
      maxHeight: maxHeight ?? this.maxHeight,
      width: width ?? this.width,
      padding: padding ?? this.padding,
      scrollPadding: scrollPadding ?? this.scrollPadding,
      decoration: decoration ?? this.decoration,
      elevation: elevation ?? this.elevation,
      direction: direction ?? this.direction,
      offset: offset ?? this.offset,
      isOverButton: isOverButton ?? this.isOverButton,
      useSafeArea: useSafeArea ?? this.useSafeArea,
      isFullScreen: isFullScreen ?? this.isFullScreen,
      useRootNavigator: useRootNavigator ?? this.useRootNavigator,
      scrollbarTheme: scrollbarTheme ?? this.scrollbarTheme,
      openInterval: openInterval ?? this.openInterval,
      dropdownBuilder: dropdownBuilder ?? this.dropdownBuilder,
    );
  }
}

class DropdownSearchData<T> {
  const DropdownSearchData({
    this.searchController,
    this.searchBarWidget,
    this.searchBarWidgetHeight,
    this.noResultsWidget,
    this.searchMatchFn,
  }) : assert(
         (searchBarWidget == null) == (searchBarWidgetHeight == null),
         'searchBarWidgetHeight should not be null when using searchBarWidget\n'
         'This is necessary to properly determine menu limits and scroll offset',
       );

  final TextEditingController? searchController;
  final Widget? searchBarWidget;
  final double? searchBarWidgetHeight;
  final Widget? noResultsWidget;
  final SearchMatchFn<T>? searchMatchFn;

  DropdownSearchData<T> copyWith({
    TextEditingController? searchController,
    Widget? searchBarWidget,
    double? searchBarWidgetHeight,
    Widget? noResultsWidget,
    SearchMatchFn<T>? searchMatchFn,
  }) {
    return DropdownSearchData<T>(
      searchController: searchController ?? this.searchController,
      searchBarWidget: searchBarWidget ?? this.searchBarWidget,
      searchBarWidgetHeight: searchBarWidgetHeight ?? this.searchBarWidgetHeight,
      noResultsWidget: noResultsWidget ?? this.noResultsWidget,
      searchMatchFn: searchMatchFn ?? this.searchMatchFn,
    );
  }
}
