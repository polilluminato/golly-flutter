/// Build-time configuration from `--dart-define-from-file=config/<model>.json`.
abstract final class Env {
  static const String modelUrl = String.fromEnvironment('MODEL_URL');
  static const String modelSha256 = String.fromEnvironment('MODEL_SHA256');
  static const String modelFileName = String.fromEnvironment('MODEL_FILE_NAME');

  // The OS reports less than the nominal RAM: a 12 GB phone shows ~11.2 GB,
  // a 16 GB PC ~15.3 GB in /proc/meminfo. Thresholds keep that margin.
  static const int minRamMbAndroid = int.fromEnvironment('MIN_RAM_MB_ANDROID', defaultValue: 11000);
  static const int minRamMbDesktop = int.fromEnvironment('MIN_RAM_MB_DESKTOP', defaultValue: 15000);
  // Model file plus LiteRT-LM's caches built on first load: ~5.6 GB measured for E4B on Linux.
  static const int minFreeDiskMb = int.fromEnvironment('MIN_FREE_DISK_MB', defaultValue: 8192);

  static const int maxTokens = int.fromEnvironment('MAX_TOKENS', defaultValue: 8192);
  static const int maxImagesPerChat = int.fromEnvironment('MAX_IMAGES_PER_CHAT', defaultValue: 4);
  static const bool isFloat32Forced = bool.fromEnvironment('FORCE_FLOAT32');

  /// Model prompt, not UI text: fixed by the spec, not localized.
  static const String systemInstruction = 'Rispondi in italiano, in modo chiaro.';
}
