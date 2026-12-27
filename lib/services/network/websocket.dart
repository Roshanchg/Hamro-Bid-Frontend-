import 'dart:developer';
import 'dart:io';

import 'package:hamro_bid/services/auth.dart';
import 'package:hamro_bid/services/network/requiredConstants.dart';
import 'package:web_socket_channel/io.dart';
import 'package:web_socket_channel/web_socket_channel.dart';
import 'package:web_socket_channel/status.dart' as status;

Future<void> testWs() async {
  final wsURL = Uri.parse(Api.ws);
  final channel = IOWebSocketChannel.connect(
    wsURL,
    headers: {"Cookie": "access_token=${Session.accessToken}"},
  );
  try {
    await channel.ready;

    channel.stream.listen(
      (message) {
        log("msg: ${message.toString()}");
        channel.sink.add("received");
      },
      onDone: () {
        log("AUTH ISSUE");
      },
      onError: (e) {
        log("Bullshit: $e");
      },
    );
  } on WebSocketChannelException catch (e) {
    final inner = e.inner;
    if (inner is WebSocketException) {
      final status = inner.httpStatusCode;
      print("STATUS: ${status}");
    }
    return;
  }
}
