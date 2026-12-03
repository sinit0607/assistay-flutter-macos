import 'package:flutter/foundation.dart' show kIsWeb, kDebugMode, defaultTargetPlatform, TargetPlatform;
import 'package:device_calendar_plus/device_calendar_plus.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:intl/intl.dart';

class QCalendarEventDetails {
  final String? id;
  final String title;
  final String? description;
  final DateTime start;
  final DateTime end;
  final String? location;
  final int? reminderBeforeMin;
  final String? recurrence;

  QCalendarEventDetails({
    this.id,
    required this.title,
    this.description,
    required this.start,
    required this.end,
    this.location,
    this.reminderBeforeMin,
    this.recurrence,
  });
}

class QCalendarEvent {
  // device_calendar_plus (it replaced device_calendar, which had no Swift Package Manager support and no release
  // since 2024). Same Info.plist keys (NSCalendarsUsageDescription, NSCalendarsFullAccessUsageDescription) and
  // Android permissions (READ_CALENDAR, WRITE_CALENDAR).
  DeviceCalendar get _calendar => DeviceCalendar.instance;

  // device_calendar_plus has an Android and an iOS implementation only (none for macOS, Windows, Linux or web),
  // so everywhere else the event goes through the Google Calendar link / .ics fallback. defaultTargetPlatform
  // rather than dart:io's Platform so a test can override it.
  bool get _isNativeSupported =>
      !kIsWeb && (defaultTargetPlatform == TargetPlatform.android || defaultTargetPlatform == TargetPlatform.iOS);

  /// Formats date for Google Calendar URL (YYYYMMDDTHHMMSSZ)
  String _formatGoogleCalendarDate(DateTime date) {
    return DateFormat("yyyyMMdd'T'HHmmss'Z'").format(date.toUtc());
  }

  /// Formats date for .ics file (YYYYMMDDTHHMMSSZ)
  String _formatIcsDate(DateTime date) {
    return DateFormat("yyyyMMdd'T'HHmmss'Z'").format(date.toUtc());
  }

  /// Create an event
  Future<String?> createEvent(QCalendarEventDetails details) async {
    if (_isNativeSupported) {
      return await _createNativeEvent(details);
    } else {
      // Fallback to Web/Desktop (Google Calendar URL or .ics)
      final success = await _createWebEvent(details);
      return success ? "web_event" : null;
    }
  }

  /// Update an event
  Future<String?> updateEvent(QCalendarEventDetails details) async {
    if (_isNativeSupported) {
      return await _createNativeEvent(details); // updates in place when details.id is set
    } else {
      final success = await _createWebEvent(details);
      return success ? details.id ?? "web_event" : null;
    }
  }

  /// Full access (read and write), asking for it once when it is not granted yet.
  Future<bool> _ensureAccess() async {
    var status = await _calendar.hasPermissions();
    if (status != CalendarPermissionStatus.granted) {
      status = await _calendar.requestPermissions();
    }
    return status == CalendarPermissionStatus.granted;
  }

  /// "Daily" / "Weekly" / "Monthly" / "Yearly" (what the CMS sends) as a rule; null for anything else.
  RecurrenceRule? _recurrenceRule(String? recurrence) {
    const frequencies = {'Daily': 'DAILY', 'Weekly': 'WEEKLY', 'Monthly': 'MONTHLY', 'Yearly': 'YEARLY'};
    final frequency = frequencies[recurrence];
    return frequency == null ? null : RecurrenceRule.fromRruleString('FREQ=$frequency');
  }

  Future<String?> _createNativeEvent(QCalendarEventDetails details) async {
    try {
      if (!await _ensureAccess()) return null;

      final reminders =
          details.reminderBeforeMin != null ? [Duration(minutes: details.reminderBeforeMin!)] : null;

      // An id means "update that event" (device_calendar's createOrUpdateEvent did the same). The recurrence
      // of an existing event is left as it is: changing a series is updateRecurring's job.
      final id = details.id;
      if (id != null && id.isNotEmpty) {
        await _calendar.updateEvent(
          instanceId: id,
          title: details.title,
          startDate: details.start,
          endDate: details.end,
          description: details.description == null ? null : Patch.set(details.description!),
          location: details.location == null ? null : Patch.set(details.location!),
          reminders: reminders == null ? null : Patch.set(reminders),
        );
        return id;
      }

      // Find default or first writable calendar
      final calendars = await _calendar.listCalendars();
      Calendar? selectedCalendar;
      for (final cal in calendars) {
        if (!cal.readOnly) {
          selectedCalendar = cal;
          // Prefer the primary calendar if available
          if (cal.isPrimary) break;
        }
      }
      if (selectedCalendar == null) return null;

      return await _calendar.createEvent(
        calendarId: selectedCalendar.id,
        title: details.title,
        startDate: details.start,
        endDate: details.end,
        description: details.description,
        location: details.location,
        recurrenceRule: _recurrenceRule(details.recurrence),
        reminders: reminders,
      );
    } catch (e) {
      if (kDebugMode) {
        print('Error creating/updating native calendar event: $e');
      }
      return null;
    }
  }

  Future<bool> _createWebEvent(QCalendarEventDetails details) async {
    final startStr = _formatGoogleCalendarDate(details.start);
    final endStr = _formatGoogleCalendarDate(details.end);

    final uri = Uri.parse('https://calendar.google.com/calendar/render').replace(
      queryParameters: {
        'action': 'TEMPLATE',
        'text': details.title,
        'dates': '$startStr/$endStr',
        if (details.description != null) 'details': details.description,
        if (details.location != null) 'location': details.location,
        if (details.recurrence != null)
          'recur': 'RRULE:FREQ=${details.recurrence!.toUpperCase()}',
      },
    );

    if (await canLaunchUrl(uri)) {
      return await launchUrl(uri, mode: LaunchMode.externalApplication);
    } else {
      // Fallback to generating ICS file via data URI
      final icsData = _generateIcs(details);
      final icsUri = Uri.parse('data:text/calendar;charset=utf8,${Uri.encodeComponent(icsData)}');
      if (await canLaunchUrl(icsUri)) {
        return await launchUrl(icsUri);
      }
    }
    return false;
  }

  String _generateIcs(QCalendarEventDetails details) {
    final buffer = StringBuffer();
    buffer.writeln('BEGIN:VCALENDAR');
    buffer.writeln('VERSION:2.0');
    buffer.writeln('BEGIN:VEVENT');
    buffer.writeln('DTSTART:${_formatIcsDate(details.start)}');
    buffer.writeln('DTEND:${_formatIcsDate(details.end)}');
    buffer.writeln('SUMMARY:${details.title}');
    if (details.description != null) buffer.writeln('DESCRIPTION:${details.description}');
    if (details.location != null) buffer.writeln('LOCATION:${details.location}');
    if (details.recurrence != null) {
      buffer.writeln('RRULE:FREQ=${details.recurrence!.toUpperCase()}');
    }
    buffer.writeln('END:VEVENT');
    buffer.writeln('END:VCALENDAR');
    return buffer.toString();
  }

  /// Read events (Not natively supported on Web/Windows/Linux)
  Future<List<Map<String, dynamic>>> readEvents({required DateTime start, required DateTime end}) async {
    if (_isNativeSupported) {
      try {
        if (!await _ensureAccess()) return [];

        // Every calendar; a recurring event comes back once per occurrence in the range.
        final events = await _calendar.listEvents(start, end);
        return [
          for (final e in events)
            {
              // the series id, as device_calendar gave; deleteEvent takes it back
              'id': e.eventId,
              'calendarId': e.calendarId,
              'title': e.title,
              'description': e.description,
              'start': e.startDate.toIso8601String(),
              'end': e.endDate.toIso8601String(),
              'location': e.location,
              'isAllDay': e.isAllDay,
            },
        ];
      } catch (e) {
        if (kDebugMode) {
            print('Error reading native calendar events: $e');
        }
        return [];
      }
    }
    if (kDebugMode) {
      print('Reading calendar events is not supported natively on this platform.');
    }
    return [];
  }

  /// Delete an event (Fallback is not fully supported on Web/Windows/Linux)
  Future<bool> deleteEvent(String eventId) async {
    if (_isNativeSupported) {
      try {
        if (!await _ensureAccess()) return false;
        try {
          await _calendar.deleteEvent(instanceId: eventId);
        } on DeviceCalendarException catch (e) {
          // A bare id of a recurring series is refused by deleteEvent; device_calendar deleted the whole
          // series for it, so do the same.
          if (e.errorCode != DeviceCalendarError.invalidArguments) rethrow;
          await _calendar.deleteRecurring(eventId, EventSpan.allEvents);
        }
        return true;
      } catch (e) {
        if (kDebugMode) {
          print('Error deleting native calendar event: $e');
        }
      }
      return false;
    }
    if (kDebugMode) {
      print('Deleting calendar events is not supported natively on this platform.');
    }
    return false;
  }
}
