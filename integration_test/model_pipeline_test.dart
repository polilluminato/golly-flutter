// ignore_for_file: avoid_print — the output is the measurement report.
import 'dart:io';

import 'package:flutter_edge_ai/flutter_edge_ai.dart';
import 'package:flutter_edge_ai_litertlm/flutter_edge_ai_litertlm.dart';
import 'package:flutter_local_ai/app/env.dart';
import 'package:flutter_local_ai/llm/generation_metrics.dart';
import 'package:flutter_local_ai/llm/llm_service.dart';
import 'package:flutter_local_ai/setup/model_installer.dart';
import 'package:flutter_local_ai/setup/sha256_file.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';

/// Real native chain on this machine: download, SHA-256, load, text and image replies.
/// Run: flutter test integration_test -d linux --dart-define-from-file=config/e4b.json
void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  Future<(String, GenerationMetrics)> ask(LlmChat chat, String text, {List<String> images = const []}) async {
    final recorder = MetricsRecorder()..start();
    final reply = StringBuffer();
    final bytes = [for (final path in images) File(path).readAsBytesSync()];
    await for (final token in chat.send(text: text, images: bytes)) {
      recorder.onToken();
      reply.write(token);
    }
    return (reply.toString(), recorder.finish());
  }

  testWidgets('model pipeline', (tester) async {
    await FlutterEdgeAi.initialize(inferenceEngines: const [LiteRtLmEngine()]);
    const installer = EdgeAiModelInstaller();
    if (!await installer.isInstalled(Env.modelFileName)) {
      await installer.install(url: Env.modelUrl, onProgress: (p) => stdout.write('\rdownload $p%'));
    } else {
      await installer.activate(Env.modelUrl);
    }
    expect(await sha256OfFile(await installer.modelPath(Env.modelFileName)), Env.modelSha256);

    final service = EdgeAiLlmService();
    final info = await service.load();
    print('\nbackend: ${info.isGpu ? 'GPU' : 'CPU'}');
    final chat = await service.openChat(const []);

    final (text, m1) = await ask(chat, 'In una frase: cos\'è l\'emoglobina?');
    print('TEXT: $text\nTTFT ${m1.timeToFirstToken.inMilliseconds} ms, ${m1.tokensPerSecond.toStringAsFixed(1)} tok/s');
    expect(text.trim(), isNotEmpty);

    final (described, m2) = await ask(chat, 'Descrivi brevemente questa immagine.',
        images: ['android/app/src/main/res/mipmap-xxxhdpi/ic_launcher.png']);
    print('IMAGE: $described\nTTFT ${m2.timeToFirstToken.inMilliseconds} ms, ${m2.tokensPerSecond.toStringAsFixed(1)} tok/s');
    expect(described.trim(), isNotEmpty);

    await chat.close();
    await service.close();
  }, timeout: const Timeout(Duration(hours: 2)));
}
