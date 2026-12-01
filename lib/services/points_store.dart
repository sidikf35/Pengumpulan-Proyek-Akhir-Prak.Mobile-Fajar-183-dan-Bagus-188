import 'package:flutter/foundation.dart';

import '../models/points.dart';
import 'api/points_service.dart';
import 'session_service.dart';

class PointsStore extends ChangeNotifier {
  PointsStore._();

  static final PointsStore instance = PointsStore._();

  int? _points;
  bool _loading = false;
  PointsResponse? _detail;

  int? get points => _points;
  bool get loading => _loading;
  PointsResponse? get detail => _detail;
  List<CoinEntry> get history => _detail?.history ?? const [];

  void setFromUser(Map<String, dynamic>? user) {
    final value = user?['points'];
    if (value is num) {
      _points = value.toInt();
      notifyListeners();
    }
  }

  void set(int value) {
    _points = value;
    if (_detail != null) {
      _detail = PointsResponse(
        message: _detail!.message,
        points: value,
        history: _detail!.history,
      );
    }
    notifyListeners();
  }

  void setDetail(PointsResponse detail) {
    _detail = detail;
    _points = detail.points;
    notifyListeners();
  }

  Future<void> refresh() async {
    if (_loading) return;
    final token = await SessionService.instance.getToken();
    if (token == null || token.isEmpty) return;

    _loading = true;
    notifyListeners();
    try {
      final fetched = await PointsService.instance.fetchPointsDetail(token: token);
      _detail = fetched;
      _points = fetched.points;
    } catch (_) {
    } finally {
      _loading = false;
      notifyListeners();
    }
  }
}

