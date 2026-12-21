/// Build-time configuration from `--dart-define-from-file=config/<model>.json`.
abstract final class Env {
  static const String modelUrl = String.fromEnvironment('MODEL_URL');
  static const String modelSha256 = String.fromEnvironment('MODEL_SHA256');
  static const String modelFileName = String.fromEnvironment('MODEL_FILE_NAME');

  /// Shown before the download; 0 = unknown, not shown.
  static const int modelSizeBytes = int.fromEnvironment('MODEL_SIZE_BYTES');

  // The OS reports less than the nominal RAM: a 12 GB phone shows ~11.2 GB,
  // a 16 GB PC ~15.3 GB in /proc/meminfo. Thresholds keep that margin.
  static const int minRamMbAndroid = int.fromEnvironment('MIN_RAM_MB_ANDROID', defaultValue: 11000);
  static const int minRamMbDesktop = int.fromEnvironment('MIN_RAM_MB_DESKTOP', defaultValue: 15000);
  // Model file plus LiteRT-LM's caches built on first load: ~5.6 GB measured for E4B on Linux.
  static const int minFreeDiskMb = int.fromEnvironment('MIN_FREE_DISK_MB', defaultValue: 8192);

  static const int maxTokens = int.fromEnvironment('MAX_TOKENS', defaultValue: 8192);
  static const int maxImagesPerChat = int.fromEnvironment('MAX_IMAGES_PER_CHAT', defaultValue: 4);
  static const bool isFloat32Forced = bool.fromEnvironment('FORCE_FLOAT32');

  /// Model prompt, not UI text: not localized.
  /// A real newline in a dart-define breaks the Dart compiler: config files write `\\n`, turned back here.
  static final String systemInstruction = const String.fromEnvironment(
    'SYSTEM_INSTRUCTION',
    defaultValue: 'Rispondi in italiano, in modo chiaro.',
  ).replaceAll(r'\n', '\n');
  /// Cap on generated tokens per reply; 0 = no cap. The engine cuts the reply mid-sentence when it hits it.
  static const int maxOutputTokens = int.fromEnvironment('MAX_OUTPUT_TOKENS');
}
