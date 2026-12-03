import 'dart:io';

/// Native (mobile/desktop) side of the Local Notification conditional-import
/// pair. The browser Notification API functions are no-ops here — native
/// delivery goes through flutter_local_notifications in
/// q_local_notification.dart instead.
Future<bool> ensureWebNotificationPermission() async => false;

void showWebNotification(String title, String body, String icon) {}

/// Downloads [url] into the system temp directory and returns the file path,
/// or null when the download fails (the notification is then shown without
/// the image — best effort, never fatal). The whole request+read is bounded
/// by one 15s timeout, and the client is always closed.
Future<String?> downloadImageToTemp(String url) async {
  if (url.isEmpty) return null;
  final client = HttpClient()..connectionTimeout = const Duration(seconds: 10);
  try {
    final uri = Uri.parse(url);
    final bytes = await () async {
      final request = await client.getUrl(uri);
      final response = await request.close();
      if (response.statusCode != 200) return <int>[];
      return response.fold<List<int>>(
          <int>[], (acc, chunk) => acc..addAll(chunk));
    }()
        .timeout(const Duration(seconds: 15));
    if (bytes.isEmpty) return null;
    final ext = uri.path.toLowerCase().endsWith('.png') ? 'png' : 'jpg';
    final file =
        File('${Directory.systemTemp.path}/q_notif_${_fnv(url)}.$ext');
    await file.writeAsBytes(bytes, flush: true);
    return file.path;
  } catch (_) {
    return null;
  } finally {
    client.close(force: true);
  }
}

int _fnv(String s) {
  var hash = 0x811c9dc5;
  for (final unit in s.codeUnits) {
    hash = ((hash ^ unit) * 0x01000193) & 0xffffffff;
  }
  return hash;
}
