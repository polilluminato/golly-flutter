import 'dart:async';
import 'dart:io';
import 'dart:isolate';

import 'package:crypto/crypto.dart';

typedef Sha256OfFile = Future<String> Function(String path, {void Function(double fraction)? onProgress});

/// Hashes [path] in a background isolate; [onProgress] gets 0..1.
Future<String> sha256OfFile(String path, {void Function(double fraction)? onProgress}) async {
  final port = ReceivePort();
  await Isolate.spawn(_hashInIsolate, (path, port.sendPort), onError: port.sendPort);
  await for (final Object? message in port) {
    if (message is double) onProgress?.call(message);
    if (message is String) {
      port.close();
      return message;
    }
    if (message is List) {
      port.close();
      throw FileSystemException('Hashing failed: ${message.first}', path);
    }
  }
  throw StateError('Hash isolate ended without a result');
}

Future<void> _hashInIsolate((String, SendPort) args) async {
  final (path, port) = args;
  final file = File(path);
  final total = await file.length();
  final sink = _DigestSink();
  final hasher = sha256.startChunkedConversion(sink);
  var done = 0;
  await for (final chunk in file.openRead()) {
    hasher.add(chunk);
    done += chunk.length;
    port.send(total == 0 ? 1.0 : done / total);
  }
  hasher.close();
  port.send(1.0);
  port.send(sink.value.toString());
}

class _DigestSink implements Sink<Digest> {
  late Digest value;
  @override
  void add(Digest data) => value = data;
  @override
  void close() {}
}
