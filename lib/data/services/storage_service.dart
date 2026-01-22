import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../../core/constants/app_constants.dart';
import '../../core/errors/app_exception.dart';
import '../../core/errors/result.dart';
import '../../core/utils/logger.dart';
import '../models/doc_session.dart';

/// Service for local storage operations
class StorageService {
  /// Load all sessions from storage
  Future<Result<List<DocSession>>> loadSessions() async {
    try {
      appLogger.d('Loading sessions from storage');
      
      final sp = await SharedPreferences.getInstance();
      final raw = sp.getString(AppConstants.sessionsStorageKey);
      
      if (raw == null || raw.trim().isEmpty) {
        appLogger.i('No sessions found in storage');
        return const Result.success([]);
      }

      final list = jsonDecode(raw) as List<dynamic>;
      final sessions = list
          .map((e) => DocSession.fromJson(e as Map<String, dynamic>))
          .toList();
      
      sessions.sort((a, b) => b.createdAt.compareTo(a.createdAt));
      
      appLogger.i('Loaded ${sessions.length} sessions from storage');
      return Result.success(sessions);
    } catch (e, stackTrace) {
      appLogger.e('Failed to load sessions', error: e, stackTrace: stackTrace);
      return Result.failure(
        'Falha ao carregar sessões',
        StorageException('Session load failed', e),
      );
    }
  }

  /// Save sessions to storage
  Future<Result<void>> saveSessions(List<DocSession> sessions) async {
    try {
      appLogger.d('Saving ${sessions.length} sessions to storage');
      
      final sp = await SharedPreferences.getInstance();
      final raw = jsonEncode(sessions.map((s) => s.toJson()).toList());
      await sp.setString(AppConstants.sessionsStorageKey, raw);
      
      appLogger.i('Successfully saved sessions to storage');
      return const Result.success(null);
    } catch (e, stackTrace) {
      appLogger.e('Failed to save sessions', error: e, stackTrace: stackTrace);
      return Result.failure(
        'Falha ao salvar sessões',
        StorageException('Session save failed', e),
      );
    }
  }

  /// Clear all sessions from storage
  Future<Result<void>> clearSessions() async {
    try {
      final sp = await SharedPreferences.getInstance();
      await sp.remove(AppConstants.sessionsStorageKey);
      
      appLogger.i('Cleared all sessions from storage');
      return const Result.success(null);
    } catch (e, stackTrace) {
      appLogger.e('Failed to clear sessions', error: e, stackTrace: stackTrace);
      return Result.failure(
        'Falha ao limpar sessões',
        StorageException('Session clear failed', e),
      );
    }
  }
}
