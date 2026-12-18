import 'package:flutter_edge_ai/flutter_edge_ai.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'model_installer.g.dart';

/// Thin seam over flutter_edge_ai so the setup flow can be tested without native code.
abstract interface class ModelInstaller {
  Future<bool> isInstalled(String fileName);
  Future<String> modelPath(String fileName);

  /// Downloads (Android: foreground service with notification) and activates.
  Future<void> install({required String url, required void Function(int percent) onProgress});

  /// Makes an already installed model the active one; downloads nothing.
  Future<void> activate(String url);
  Future<void> uninstall(String fileName);
}

class EdgeAiModelInstaller implements ModelInstaller {
  const EdgeAiModelInstaller();

  InferenceInstallationBuilder _builder() =>
      FlutterEdgeAi.installModel(modelType: ModelType.gemma4, fileType: ModelFileType.litertlm);

  @override
  Future<bool> isInstalled(String fileName) => FlutterEdgeAi.isModelInstalled(fileName);

  @override
  Future<String> modelPath(String fileName) => FlutterEdgeAi.getModelPath(fileName);

  @override
  Future<void> install({required String url, required void Function(int percent) onProgress}) =>
      _builder().fromNetwork(url, foreground: true).withProgress(onProgress).install();

  // install() is idempotent: on a file already present it only re-activates it.
  @override
  Future<void> activate(String url) => _builder().fromNetwork(url).install();

  @override
  Future<void> uninstall(String fileName) => FlutterEdgeAi.uninstallModel(fileName);
}

@Riverpod(keepAlive: true)
ModelInstaller modelInstaller(Ref ref) => const EdgeAiModelInstaller();
