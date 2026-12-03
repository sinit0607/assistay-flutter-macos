part of 'kuick_dropdown_button.dart';

class DropdownSeparator<T> extends DropdownItem<T> {
  const DropdownSeparator({
    required super.child,
    super.height,
    super.enabled = false,
    super.key,
  });
}
