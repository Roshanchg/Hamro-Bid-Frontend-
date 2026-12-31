import 'dart:async';
import 'dart:convert';
import 'dart:developer';

import 'package:hamro_bid/services/auth.dart';
import 'package:hamro_bid/services/network/refreshAuth.dart';
import 'package:hamro_bid/services/network/requiredConstants.dart';
import 'package:web_socket_channel/io.dart';
import 'package:web_socket_channel/web_socket_channel.dart';

class Wsservice {
  static final Wsservice instance = Wsservice._();
  Wsservice._();

  final _events = StreamController<Map<String, dynamic>>.broadcast();
  Stream<Map<String, dynamic>> get events => _events.stream;

  WebSocketChannel? _channel;
  StreamSubscription? _sub;
  Timer? _pingTimer;
  Timer? _reconnectTimer;
  bool _isConnecting = false;
  bool _manualClose = false;
  final Set<String> _subs = {};

  Future<void> connect({bool retry = true}) async {
    if (_isConnecting || _channel != null) return;
    final token = Session.accessToken;
    if (token == null) return;
    _manualClose = false;
    _isConnecting = true;
    _reconnectTimer?.cancel();
    _reconnectTimer = null;
    try {
      final ch = IOWebSocketChannel.connect(
        Uri.parse(Api.ws),
        headers: {"Cookie": "access_token=$token"},
      );
      await ch.ready;
      if (_manualClose) {
        try {
          ch.sink.close(1000);
        } catch (_) {}
        return;
      }
      _channel = ch;

      _sub = ch.stream.listen(
        _onMessage,
        onDone: () => _onDone(ch, retry: retry),
        onError: (_) => _onDone(ch, retry: retry),
      );

      for (final id in _subs) {
        _send({"type": "subscribe", "item_id": id});
      }

      _pingTimer?.cancel();
      _pingTimer = Timer.periodic(
        const Duration(seconds: 15),
        (_) => _send({"type": "ping"}),
      );
      log("Connected");
    } catch (_) {
      _closeSocket();
      _scheduleReconnect();
    } finally {
      _isConnecting = false;
    }
  }

  Future<void> _onDone(WebSocketChannel ch, {required bool retry}) async {
    if (!identical(_channel, ch)) return;
    final code = ch.closeCode;
    log("WS DONE code=$code");

    _closeSocket();
    if (_manualClose) {
      _manualClose = false;
      return;
    }

    if (code == 4401) {
      if (!retry) return;
      final res = await refreshAuth();
      if (res.ok) await connect(retry: false);
      return;
    }

    if (code == 1000) return;
    _scheduleReconnect();
  }

  void _scheduleReconnect() {
    if (_manualClose) return;
    _reconnectTimer?.cancel();
    _reconnectTimer = Timer(const Duration(seconds: 3), () => connect());
  }

  void _closeSocket() {
    _pingTimer?.cancel();
    _pingTimer = null;
    _sub?.cancel();
    _sub = null;
    try {
      _channel?.sink.close(1000);
    } catch (_) {}
    _channel = null;
  }

  Future<void> subscribe(String item_id) async {
    await connect();
    _subs.add(item_id);
    _send({"type": "subscribe", "item_id": item_id});
    log("SUBSCRIBED ${item_id}");
  }

  void unsubscribe(String item_id) {
    _subs.remove(item_id);
    _send({"type": "unsubscribe", "item_id": item_id});
    log("UNSUBSCRIBED ${item_id}");
  }

  void disconnect() {
    log("Disconnecting");
    _manualClose = true;
    _reconnectTimer?.cancel();
    _reconnectTimer = null;
    _closeSocket();
    _subs.clear();
  }

  void _send(Map<String, dynamic> data) {
    if (_channel == null) {
      log("SEND DROPPED $data");
    }
    try {
      _channel?.sink.add(jsonEncode(data));
    } catch (_) {}
  }

  void _onMessage(dynamic msg) {
    try {
      final jsonmsg = jsonDecode(msg) as Map<String, dynamic>;
      if (jsonmsg["type"] == "pong") {
        log("pong");
        return;
      }

      _events.add(jsonmsg);
    } catch (e) {
      log("ERROR WHILE PARSING. $e");
    }
  }
}
