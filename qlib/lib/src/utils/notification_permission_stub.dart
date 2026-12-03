/// Native side of the Request Notification Permission conditional-import pair.
/// Mobile and desktop go through the notifications plugin and permission_handler
/// instead (see q_notification_permission.dart).
String currentWebNotificationPermission() => 'unsupported';

Future<String> requestWebNotificationPermission() async => 'unsupported';
