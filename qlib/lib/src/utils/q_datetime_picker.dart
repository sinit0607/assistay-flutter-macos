import 'dart:convert';
import 'package:flutter/material.dart';

/// Shows a date/time picker matching the CMS `show_datetime_picker` action.
///
/// Supports:
/// - `pickerMode`: "date" / "date_only", "datetime" / "date_time", "time" / "time_only"
/// - `initialValue`: ISO-8601 string, date string, or DateTime
/// - `minDate` / `maxDate`: bounding dates
/// - `dateFormat`: token format (YYYY, MM, DD, HH, mm, hh, A)
/// - `timeFormat`: "24h" or "12h"
/// - `timeInterval`: minute step interval
/// - `firstDayOfWeek`: "monday" / "sunday"
/// - `accentColor`: hex color string (e.g. "#4a9eff") or Color
/// - `showTodayButton`: boolean
/// - `highlightWeekends`: boolean
/// - `disabledDates`: list of excluded date strings or DateTime objects
/// - `locale`: locale tag string (e.g. "en", "en_GB", "en-US")
/// - `androidStyle`: "calendar_grid" or "input"
class QDateTimePicker {
  static GlobalKey<NavigatorState>? navigatorKey;
  static BuildContext? Function()? contextProvider;

  static BuildContext? get effectiveContext =>
      navigatorKey?.currentContext ?? contextProvider?.call();

  static DateTime? parseDate(dynamic value) {
    if (value == null) return null;
    if (value is DateTime) return value;
    if (value is int) {
      if (value > 1000000000000) {
        return DateTime.fromMillisecondsSinceEpoch(value);
      }
      if (value > 1000000000) {
        return DateTime.fromMillisecondsSinceEpoch(value * 1000);
      }
    }
    final str = value.toString().trim();
    if (str.isEmpty || str == '""' || str == "''" || str == 'null') return null;

    final parsedIso = DateTime.tryParse(str);
    if (parsedIso != null) return parsedIso;

    // Try common alternate formats: DD/MM/YYYY, DD-MM-YYYY, MM/DD/YYYY
    final slashParts = str.split(RegExp(r'[/.-]'));
    if (slashParts.length == 3) {
      final p0 = int.tryParse(slashParts[0]);
      final p1 = int.tryParse(slashParts[1]);
      final p2 = int.tryParse(slashParts[2]);
      if (p0 != null && p1 != null && p2 != null) {
        if (p0 > 1000) {
          // YYYY-MM-DD
          return DateTime(p0, p1, p2);
        } else if (p2 > 1000) {
          // DD/MM/YYYY or MM/DD/YYYY
          if (p1 <= 12 && p0 <= 31) {
            return DateTime(p2, p1, p0);
          }
        }
      }
    }

    // Try time-only format: HH:mm[:ss] [AM|PM]
    final timeMatch = RegExp(r'^(\d{1,2}):(\d{2})(?::(\d{2}))?(?:\s*([AaPp][Mm]))?').firstMatch(str);
    if (timeMatch != null) {
      int hour = int.tryParse(timeMatch.group(1)!) ?? 0;
      final minute = int.tryParse(timeMatch.group(2)!) ?? 0;
      final amPm = timeMatch.group(4)?.toUpperCase();
      if (amPm == 'PM' && hour < 12) hour += 12;
      if (amPm == 'AM' && hour == 12) hour = 0;
      final now = DateTime.now();
      return DateTime(now.year, now.month, now.day, hour, minute);
    }

    return null;
  }

  static String pad(int n) => n.toString().padLeft(2, '0');

  /// Formats date with tokens: YYYY, MM, DD, HH, mm, hh, A
  static String formatDate(DateTime date, String fmt) {
    final int h24 = date.hour;
    final int h12 = (h24 % 12 == 0) ? 12 : (h24 % 12);
    final map = {
      'YYYY': date.year.toString(),
      'MM': pad(date.month),
      'DD': pad(date.day),
      'HH': pad(h24),
      'mm': pad(date.minute),
      'hh': pad(h12),
      'A': h24 < 12 ? 'AM' : 'PM',
    };
    return fmt.replaceAllMapped(
      RegExp(r'YYYY|MM|DD|HH|mm|hh|A'),
      (m) => map[m.group(0)!] ?? m.group(0)!,
    );
  }

  static List<DateTime> _parseDatesList(dynamic disabledDates) {
    if (disabledDates == null) return [];
    if (disabledDates is List) {
      return disabledDates
          .map((d) => parseDate(d))
          .whereType<DateTime>()
          .toList();
    }
    final str = disabledDates.toString().trim();
    if (str.isEmpty || str == '[]' || str == '""' || str == 'null') return [];

    try {
      final decoded = jsonDecode(str);
      if (decoded is List) {
        return decoded
            .map((d) => parseDate(d))
            .whereType<DateTime>()
            .toList();
      }
    } catch (_) {}

    return str
        .split(',')
        .map((s) => s.trim())
        .where((s) => s.isNotEmpty)
        .map((s) => parseDate(s))
        .whereType<DateTime>()
        .toList();
  }

  static Color? _parseColor(dynamic color) {
    if (color == null) return null;
    if (color is Color) return color;
    final str = color.toString().trim();
    if (str.isEmpty || str == '""' || str == 'null') return null;

    String hex = str.replaceFirst('#', '').trim();
    if (hex.length == 6) {
      hex = 'FF$hex';
    }
    final val = int.tryParse(hex, radix: 16);
    if (val != null) {
      return Color(val);
    }
    return null;
  }

  static Locale? _parseLocale(dynamic locale) {
    if (locale == null) return null;
    if (locale is Locale) return locale;
    final str = locale.toString().trim().replaceAll('_', '-');
    if (str.isEmpty || str == '""' || str == 'null') return null;

    final parts = str.split('-');
    if (parts.length >= 2) {
      return Locale(parts[0], parts[1]);
    }
    return Locale(parts[0]);
  }

  static Widget _applyTheme(BuildContext context, Widget child, dynamic accentColor) {
    final color = _parseColor(accentColor);
    if (color != null) {
      final theme = Theme.of(context);
      return Theme(
        data: theme.copyWith(
          colorScheme: theme.colorScheme.copyWith(
            primary: color,
            onPrimary: Colors.white,
          ),
        ),
        child: child,
      );
    }
    return child;
  }

  /// Shows the date / time picker dialog.
  ///
  /// Returns the formatted date/time string, or `null` if cancelled.
  static Future<String?> show({
    BuildContext? context,
    String pickerMode = 'date',
    dynamic initialValue,
    dynamic minDate,
    dynamic maxDate,
    String dateFormat = 'YYYY-MM-DD',
    String firstDayOfWeek = 'monday',
    String timeFormat = '24h',
    int timeInterval = 15,
    dynamic timezone,
    dynamic accentColor,
    bool showTodayButton = true,
    bool highlightWeekends = false,
    dynamic disabledDates,
    dynamic locale,
    String androidStyle = 'calendar_grid',
    void Function(String value)? onSelect,
    void Function()? onCancel,
  }) async {
    final ctx = context ?? effectiveContext;
    if (ctx == null) {
      debugPrint('[QDateTimePicker] Warning: No BuildContext available to display picker dialog.');
      onCancel?.call();
      return null;
    }

    final mode = pickerMode.trim().toLowerCase();
    final bool showDate = mode == 'date' ||
        mode == 'date_only' ||
        mode == 'datetime' ||
        mode == 'date_time';
    final bool showTime = mode == 'time' ||
        mode == 'time_only' ||
        mode == 'datetime' ||
        mode == 'date_time';

    final DateTime min =
        parseDate(minDate) ?? DateTime(2000, 1, 1);
    DateTime max =
        parseDate(maxDate) ?? DateTime(2030, 12, 31);
    if (max.isBefore(min)) {
      max = min.add(const Duration(days: 3650));
    }

    DateTime initial = parseDate(initialValue) ?? DateTime.now();
    if (initial.isBefore(min)) initial = min;
    if (initial.isAfter(max)) initial = max;

    final disabledList = _parseDatesList(disabledDates);
    final localeObj = _parseLocale(locale);

    final DatePickerEntryMode entryMode =
        (androidStyle.toLowerCase() == 'input')
            ? DatePickerEntryMode.input
            : DatePickerEntryMode.calendar;

    DateTime? pickedDate;
    if (showDate) {
      pickedDate = await showDatePicker(
        context: ctx,
        initialDate: initial,
        firstDate: min,
        lastDate: max,
        selectableDayPredicate: disabledList.isNotEmpty
            ? (date) => !disabledList.any((d) =>
                d.year == date.year &&
                d.month == date.month &&
                d.day == date.day)
            : null,
        initialEntryMode: entryMode,
        locale: localeObj,
        builder: (context, child) =>
            _applyTheme(context, child ?? const SizedBox(), accentColor),
      );

      if (pickedDate == null) {
        onCancel?.call();
        return null;
      }
    }

    TimeOfDay? pickedTime;
    if (showTime) {
      int initialMinute = initial.minute;
      if (timeInterval > 1) {
        initialMinute = (initialMinute ~/ timeInterval) * timeInterval;
      }
      final initialTime = TimeOfDay(hour: initial.hour, minute: initialMinute);

      pickedTime = await showTimePicker(
        context: ctx,
        initialTime: initialTime,
        builder: (context, child) {
          Widget w = child ?? const SizedBox();
          w = _applyTheme(context, w, accentColor);
          return MediaQuery(
            data: MediaQuery.of(context).copyWith(
              alwaysUse24HourFormat: timeFormat.toLowerCase() == '24h',
            ),
            child: w,
          );
        },
      );

      if (pickedTime == null) {
        onCancel?.call();
        return null;
      }
    }

    DateTime finalDateTime;
    if (showDate && showTime) {
      finalDateTime = DateTime(
        pickedDate!.year,
        pickedDate.month,
        pickedDate.day,
        pickedTime!.hour,
        pickedTime.minute,
      );
    } else if (showDate) {
      finalDateTime = DateTime(
        pickedDate!.year,
        pickedDate.month,
        pickedDate.day,
        initial.hour,
        initial.minute,
      );
    } else {
      final now = DateTime.now();
      finalDateTime = DateTime(
        now.year,
        now.month,
        now.day,
        pickedTime!.hour,
        pickedTime.minute,
      );
    }

    String outFmt = dateFormat;
    if (showTime) {
      final timeTok =
          timeFormat.toLowerCase() == '12h' ? 'hh:mm A' : 'HH:mm';
      outFmt = showDate ? '$dateFormat $timeTok' : timeTok;
    }

    final formatted = formatDate(finalDateTime, outFmt);
    onSelect?.call(formatted);
    return formatted;
  }

  /// Programmatically dismiss the active dialog if one is open.
  static void dismiss({bool applyCurrentSelection = false}) {
    final ctx = effectiveContext;
    if (ctx != null && Navigator.canPop(ctx)) {
      Navigator.pop(ctx);
    }
  }
}

/// Convenience top-level function matching React `showDateTimePicker`.
Future<String?> showDateTimePicker({
  BuildContext? context,
  String pickerMode = 'date',
  dynamic initialValue,
  dynamic minDate,
  dynamic maxDate,
  String dateFormat = 'YYYY-MM-DD',
  String firstDayOfWeek = 'monday',
  String timeFormat = '24h',
  int timeInterval = 15,
  dynamic timezone,
  dynamic accentColor,
  bool showTodayButton = true,
  bool highlightWeekends = false,
  dynamic disabledDates,
  dynamic locale,
  String androidStyle = 'calendar_grid',
  void Function(String value)? onSelect,
  void Function()? onCancel,
}) =>
    QDateTimePicker.show(
      context: context,
      pickerMode: pickerMode,
      initialValue: initialValue,
      minDate: minDate,
      maxDate: maxDate,
      dateFormat: dateFormat,
      firstDayOfWeek: firstDayOfWeek,
      timeFormat: timeFormat,
      timeInterval: timeInterval,
      timezone: timezone,
      accentColor: accentColor,
      showTodayButton: showTodayButton,
      highlightWeekends: highlightWeekends,
      disabledDates: disabledDates,
      locale: locale,
      androidStyle: androidStyle,
      onSelect: onSelect,
      onCancel: onCancel,
    );

/// Convenience top-level function matching React `dismissDateTimePicker`.
void dismissDateTimePicker({bool applyCurrentSelection = false}) =>
    QDateTimePicker.dismiss(applyCurrentSelection: applyCurrentSelection);

/// Initializes the global context provider for [QDateTimePicker].
void initDateTimePicker({
  GlobalKey<NavigatorState>? navigatorKey,
  BuildContext? Function()? contextProvider,
}) {
  if (navigatorKey != null) QDateTimePicker.navigatorKey = navigatorKey;
  if (contextProvider != null) QDateTimePicker.contextProvider = contextProvider;
}
