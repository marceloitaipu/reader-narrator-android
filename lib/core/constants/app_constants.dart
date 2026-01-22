/// App-wide constants
class AppConstants {
  // Storage keys
  static const String sessionsStorageKey = 'rn_sessions_v1';
  
  // TTS settings
  static const double defaultSpeechRate = 0.45;
  static const double minSpeechRate = 0.2;
  static const double maxSpeechRate = 0.8;
  
  static const double defaultPitch = 1.0;
  static const double minPitch = 0.7;
  static const double maxPitch = 1.4;
  
  static const String defaultLanguage = 'pt-BR';
  
  // Translation
  static const String defaultSourceLanguage = 'en';
  static const String defaultTargetLanguage = 'pt';
  
  // Text processing
  static const int maxChunkLength = 900;
  static const int minChunkCut = 200;
  
  // OCR settings
  static const int imageQuality = 85;
  static const int pdfRenderScale = 2;
  
  // UI
  static const int minTextLengthForScannedPdf = 80;
  static const int textPreviewLength = 140;
}
