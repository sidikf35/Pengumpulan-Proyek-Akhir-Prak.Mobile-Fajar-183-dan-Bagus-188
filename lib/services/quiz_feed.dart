import 'package:flutter/foundation.dart';

import '../models/quiz.dart';
import 'api/api_client.dart';
import 'cache/quiz_cache_service.dart';
import 'quiz_index.dart';
import 'api/quiz_service.dart';
import 'session_service.dart';

typedef QuizFeedResult = ({QuizIndex? index, String? error, bool needsAuth});

class QuizFeed {
  QuizFeed._();

  static Future<QuizIndex?> readCachedMine() async {
    final cached = await QuizCacheService.instance.readMine();
    if (cached == null) return null;
    return QuizIndex.fromCache(cached);
  }

  static Future<QuizIndex?> readCachedAll() async {
    final cached = await QuizCacheService.instance.readAll();
    if (cached == null) return null;
    return QuizIndex.fromCache(cached);
  }

  static Future<QuizFeedResult> loadMine() async {
    final cached = await readCachedMine();
    if (cached != null) return _ok(cached);
    return syncMine();
  }

  static Future<QuizFeedResult> loadAll() async {
    final cached = await readCachedAll();
    if (cached != null) return _ok(cached);
    return syncAll();
  }

  static Future<QuizFeedResult> syncMine() async {
    return _guard('Quiz sync error', () async {
      final token = await SessionService.instance.getToken();
      if (token == null) return null;
      final data = await QuizService.instance.getMyQuizzes(token);
      final cache = await QuizCacheService.instance.saveMyQuizzes(data);
      return QuizIndex.fromCache(cache);
    });
  }

  static Future<QuizFeedResult> syncAll() async {
    return _guard('Quizzes sync error', () async {
      final token = await SessionService.instance.getToken();
      if (token == null) return null;
      final data = await QuizService.instance.getQuizzes(token);
      final cache = await QuizCacheService.instance.saveAllQuizzes(data);
      return QuizIndex.fromCache(cache);
    });
  }

  static Future<Quizes?> readCachedQuizById(String quizId) {
    return QuizCacheService.instance.getQuizById(quizId);
  }

  static QuizFeedResult _ok(QuizIndex index) =>
      (index: index, error: null, needsAuth: false);

  static Future<QuizFeedResult> _guard(
    String debugLabel,
    Future<QuizIndex?> Function() run,
  ) async {
    try {
      final index = await run();
      if (index == null) return _needsAuth();
      return _ok(index);
    } on ApiException catch (e) {
      if (e.statusCode == 401) {
        await SessionService.instance.clear();
        return _needsAuth();
      }
      return (index: null, error: e.message, needsAuth: false);
    } catch (e) {
      debugPrint('$debugLabel: $e');
      return (
        index: null,
        error: 'Tidak dapat terhubung ke server. ($e)',
        needsAuth: false,
      );
    }
  }

  static QuizFeedResult _needsAuth() =>
      (index: null, error: null, needsAuth: true);
}
