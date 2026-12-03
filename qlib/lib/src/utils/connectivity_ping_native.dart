import 'dart:async';
import 'dart:io';

/// True when [url] answers at all within [timeout]. The status code does not
/// matter — a 404 still proves the network reaches the host. A refusal, DNS
/// failure, bad URL or timeout is false.
Future<bool> pingReachable(String url, Duration timeout) async {
  final client = HttpClient()..connectionTimeout = timeout;
  try {
    await (() async {
      final request = await client.getUrl(Uri.parse(url));
      final response = await request.close();
      await response.drain<void>();
    })()
        .timeout(timeout);
    return true;
  } catch (_) {
    return false;
  } finally {
    client.close(force: true);
  }
}
