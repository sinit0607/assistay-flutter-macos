import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'package:flutter/foundation.dart';

/// Pusher realtime WebSocket client matching the CMS `realtime_push` action.
///
/// Implements the standard Pusher WebSocket protocol (version 7):
/// - automatic connection and reconnection
/// - subscribe to channels
/// - ping/pong keepalive
/// - global event dispatcher
class QPusherClient {
  static final QPusherClient shared = QPusherClient._();
  QPusherClient._();

  final Map<String, List<void Function(dynamic data, String event)>> _channelListeners = {};
  final Set<String> _subscribedChannels = {};
  WebSocket? _socket;
  Timer? _reconnectTimer;
  Timer? _pingTimer;
  bool _isConnected = false;
  bool _isConnecting = false;
  String _appKey = '472d5b8e9a9fe4a6812d';
  String _cluster = 'eu';

  void init({String? appKey, String? cluster}) {
    bool changed = false;
    if (appKey != null && appKey.isNotEmpty && appKey != _appKey) {
      _appKey = appKey;
      changed = true;
    }
    if (cluster != null && cluster.isNotEmpty && cluster != _cluster) {
      _cluster = cluster;
      changed = true;
    }
    if (changed && _isConnected) {
      _reconnect();
    }
  }

  Future<void> subscribe({
    required String channel,
    String? event,
    required void Function(dynamic payload) onMessage,
  }) async {
    final cleanChannel = channel.trim();
    if (cleanChannel.isEmpty) return;

    debugPrint('[QPusher] Registering listener for channel: $cleanChannel (event: $event)');
    // Replace listener for channel to avoid duplicate listeners on page remounts/rebuilds
    _channelListeners[cleanChannel] = [
      (data, ev) {
        if (event == null || event == '*' || event.isEmpty || ev == event) {
          onMessage(data);
        }
      }
    ];

    if (!_subscribedChannels.contains(cleanChannel)) {
      _subscribedChannels.add(cleanChannel);
      if (_isConnected && _socket != null) {
        _sendSubscribe(cleanChannel);
      }
    }

    _ensureConnected();
  }

  void _ensureConnected() {
    if (_isConnected || _isConnecting) return;
    _connect();
  }

  Future<void> _connect() async {
    if (_isConnecting) return;
    _isConnecting = true;

    try {
      final uri = Uri.parse(
        'wss://ws-$_cluster.pusher.com/app/$_appKey?protocol=7&client=flutter&version=1.0.0&flash=false',
      );
      debugPrint('[QPusher] Connecting to $uri');
      final socket = await WebSocket.connect(uri.toString()).timeout(
        const Duration(seconds: 10),
      );

      _socket = socket;
      _isConnected = true;
      _isConnecting = false;
      debugPrint('[QPusher] Connected to Pusher server');

      _startPingTimer();

      socket.listen(
        (message) {
          _handleMessage(message);
        },
        onError: (err) {
          debugPrint('[QPusher] WebSocket error: $err');
          _reconnect();
        },
        onDone: () {
          debugPrint('[QPusher] WebSocket disconnected');
          _reconnect();
        },
        cancelOnError: true,
      );

      // Subscribe to all registered channels
      for (final ch in _subscribedChannels) {
        _sendSubscribe(ch);
      }
    } catch (e) {
      debugPrint('[QPusher] Connection attempt failed: $e');
      _isConnecting = false;
      _reconnect();
    }
  }

  void _startPingTimer() {
    _pingTimer?.cancel();
    _pingTimer = Timer.periodic(const Duration(seconds: 45), (timer) {
      if (_isConnected && _socket != null) {
        try {
          _socket!.add(jsonEncode({'event': 'pusher:ping', 'data': {}}));
        } catch (_) {}
      }
    });
  }

  void _sendSubscribe(String channel) {
    if (_socket != null && _isConnected) {
      final msg = jsonEncode({
        'event': 'pusher:subscribe',
        'data': {'channel': channel},
      });
      _socket!.add(msg);
      debugPrint('[QPusher] Sent pusher:subscribe -> $channel');
    }
  }

  void _handleMessage(dynamic raw) {
    try {
      final str = raw.toString();
      final map = jsonDecode(str);
      if (map is! Map<String, dynamic>) return;

      final event = map['event']?.toString() ?? '';
      final channel = map['channel']?.toString();
      final dynamic rawData = map['data'];

      // Keepalive ping/pong
      if (event == 'pusher:ping') {
        _socket?.add(jsonEncode({'event': 'pusher:pong', 'data': {}}));
        return;
      }
      if (event == 'pusher:pong') {
        return;
      }

      // Protocol and internal handshake frames (e.g. pusher_internal:subscription_succeeded)
      // are transport control frames, NOT application data payloads.
      if (event.startsWith('pusher:') || event.startsWith('pusher_internal:')) {
        debugPrint('[QPusher] Protocol frame: $event');
        return;
      }

      dynamic payload = rawData;
      if (rawData is String) {
        try {
          payload = jsonDecode(rawData);
        } catch (_) {
          payload = rawData;
        }
      }

      debugPrint('[QPusher] Inbound event: $event on channel: $channel payload: $payload');

      if (channel != null && _channelListeners.containsKey(channel)) {
        for (final listener in _channelListeners[channel]!) {
          try {
            listener(payload, event);
          } catch (e, st) {
            debugPrint('[QPusher] Error in channel callback: $e\n$st');
          }
        }
      }
    } catch (e) {
      debugPrint('[QPusher] Message parse error: $e');
    }
  }

  void _reconnect() {
    _isConnected = false;
    _isConnecting = false;
    _pingTimer?.cancel();
    try {
      _socket?.close();
    } catch (_) {}
    _socket = null;
    _reconnectTimer?.cancel();
    _reconnectTimer = Timer(const Duration(seconds: 4), () {
      if (_subscribedChannels.isNotEmpty) {
        _connect();
      }
    });
  }

  void unsubscribe(String channel) {
    _channelListeners.remove(channel);
    _subscribedChannels.remove(channel);
    if (_socket != null && _isConnected) {
      _socket!.add(jsonEncode({
        'event': 'pusher:unsubscribe',
        'data': {'channel': channel},
      }));
    }
  }
}
