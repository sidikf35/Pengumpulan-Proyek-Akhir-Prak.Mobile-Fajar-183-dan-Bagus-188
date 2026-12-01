import 'dart:async';
import 'dart:convert';

import 'package:web_socket_channel/io.dart';

import '../../models/room_message.dart';
import 'api_client.dart';
import '../device_service.dart';

enum RoomSocketStatus { connecting, connected, reconnecting, disconnected }

class RoomSocket {
  RoomSocket({
    required this.roomToken,
    required this.loginToken,
    this.name = '',
    this.maxAttempts = 4,
  });

  final String roomToken;

  final String loginToken;

  final String name;

  final int maxAttempts;

  final _messages = StreamController<RoomMessage>.broadcast();
  final _statuses = StreamController<RoomSocketStatus>.broadcast();

  Stream<RoomMessage> get messages => _messages.stream;
  Stream<RoomSocketStatus> get statuses => _statuses.stream;

  IOWebSocketChannel? _channel;
  StreamSubscription<dynamic>? _sub;
  Timer? _reconnectTimer;
  int _attempts = 0;
  bool _disposed = false;

  bool get isConnected => _channel != null;

  void connect() {
    if (_disposed) return;
    _reconnectTimer?.cancel();
    _attempts = 0;
    _open(isRetry: false);
  }

  void sendBroadcast(String data) {
    final channel = _channel;
    if (channel == null) return;
    channel.sink.add(jsonEncode({'type': 'broadcast', 'data': data}));
  }

  void sendReaction(String emoji) {
    final channel = _channel;
    if (channel == null) return;
    channel.sink.add(
      jsonEncode({
        'type': 'reaction',
        'data': {'emoji': emoji},
      }),
    );
  }

  static String? parseReaction(Object? data) {
    if (data is Map) {
      final emoji = data['emoji'];
      if (emoji is String && emoji.isNotEmpty) return emoji;
    }
    return null;
  }

  void dispose() {
    _disposed = true;
    _reconnectTimer?.cancel();
    _sub?.cancel();
    _sub = null;
    _channel?.sink.close();
    _channel = null;
    _messages.close();
    _statuses.close();
  }

  void _open({required bool isRetry}) {
    if (_disposed) return;
    _statuses.add(
      isRetry ? RoomSocketStatus.reconnecting : RoomSocketStatus.connecting,
    );

    try {
      final channel = IOWebSocketChannel.connect(
        _handshakeUri(),
        headers: {
          'Authorization': 'Bearer $loginToken',
          'User-Agent': DeviceService.instance.userAgent,
        },
        pingInterval: const Duration(seconds: 30),
      );
      _channel = channel;
      _sub = channel.stream.listen(
        _onData,
        onError: (_) => _scheduleReconnect(),
        onDone: _scheduleReconnect,
        cancelOnError: true,
      );
    } catch (_) {
      _scheduleReconnect();
    }
  }

  void _onData(dynamic raw) {
    if (raw is! String) return;
    try {
      final decoded = jsonDecode(raw);
      if (decoded is! Map) return;
      final message = RoomMessage.fromJson(decoded.cast<String, dynamic>());
      if (message.type == 'connected') {
        _attempts = 0;
        _statuses.add(RoomSocketStatus.connected);
      }
      _messages.add(message);
    } catch (_) {
    }
  }

  void _scheduleReconnect() {
    if (_disposed) return;
    if (_reconnectTimer?.isActive ?? false) return;
    _sub?.cancel();
    _sub = null;
    _channel = null;

    if (_attempts >= maxAttempts) {
      _statuses.add(RoomSocketStatus.disconnected);
      return;
    }

    final delay = Duration(seconds: 1 << _attempts); 
    _attempts++;
    _statuses.add(RoomSocketStatus.reconnecting);
    _reconnectTimer = Timer(delay, () => _open(isRetry: true));
  }

  Uri _handshakeUri() {
    final base = Uri.parse(ApiClient.instance.baseUrl);
    return Uri(
      scheme: base.scheme == 'https' ? 'wss' : 'ws',
      host: base.host,
      port: base.port, 
      path: '/api/rooms',
      queryParameters: {'token': roomToken, if (name.isNotEmpty) 'name': name},
    );
  }
}
