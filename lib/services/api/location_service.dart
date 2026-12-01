import 'dart:convert';

import 'package:geolocator/geolocator.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../helpers/json.dart';
import '../../models/region_location.dart';
import 'api_client.dart';

typedef PositionProvider = Future<Position?> Function();

enum LocationAccess {
  granted,

  denied,

  deniedForever,

  serviceDisabled,

  unavailable,
}

class LocationService {
  LocationService._(this._api, this._positionProvider);

  LocationService.withApi(ApiClient api, {PositionProvider? positionProvider})
    : this._(api, positionProvider ?? devicePosition);

  static final LocationService instance = LocationService._(
    ApiClient.instance,
    devicePosition,
  );

  static const String _kCacheKey = 'region_location';
  static const String _kEnabledKey = 'region_location_enabled';
  static const int _kCacheVersion = 2;

  final ApiClient _api;
  final PositionProvider _positionProvider;

  Future<bool> isEnabled() async {
    final prefs = await SharedPreferences.getInstance();
    final explicit = prefs.getBool(_kEnabledKey);
    if (explicit != null) return explicit;
    return prefs.containsKey(_kCacheKey);
  }

  Future<void> setEnabled(bool enabled) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_kEnabledKey, enabled);
    if (!enabled) {
      await clearCache();
    }
  }

  Future<void> clearCache() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_kCacheKey);
  }

  Future<LocationResult> submit({
    required String token,
    required double latitude,
    required double longitude,
    double? accuracy,
  }) async {
    final response = await _api.get(
      '/api/location?latitude=$latitude&longitude=$longitude',
      token: token,
    );
    final data = ApiClient.decode(response);
    if (response.statusCode != 200) {
      throw ApiException(
        ApiClient.message(data),
        statusCode: response.statusCode,
      );
    }
    final result = LocationResult.fromJson(jsonMap(data));
    await _writeCache(result);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_kEnabledKey, true);
    return result;
  }

  Future<LocationResult?> locate({required String token}) async {
    try {
      final position = await _positionProvider();
      if (position == null) return null;
      return await submit(
        token: token,
        latitude: position.latitude,
        longitude: position.longitude,
        accuracy: position.accuracy,
      );
    } catch (_) {
      return null;
    }
  }

  Future<LocationResult?> readCached() async {
    final prefs = await SharedPreferences.getInstance();
    if (prefs.getBool(_kEnabledKey) == false) return null;
    final raw = prefs.getString(_kCacheKey);
    if (raw == null) return null;
    try {
      final decoded = jsonDecode(raw);
      if (decoded is Map) {
        final map = decoded.cast<String, dynamic>();
        if (map.containsKey('result')) {
          return LocationResult.fromJson(jsonMap(map['result']));
        }
        return LocationResult.fromJson(map);
      }
    } catch (_) {
      return null;
    }
    return null;
  }

  Future<void> _writeCache(LocationResult result) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(
      _kCacheKey,
      jsonEncode({
        'version': _kCacheVersion,
        'savedAt': DateTime.now().toIso8601String(),
        'result': result.toJson(),
      }),
    );
  }

  static Future<LocationAccess> checkCurrentPermission() async {
    try {
      if (!await Geolocator.isLocationServiceEnabled()) {
        return LocationAccess.serviceDisabled;
      }
      final permission = await Geolocator.checkPermission();
      switch (permission) {
        case LocationPermission.whileInUse:
        case LocationPermission.always:
          return LocationAccess.granted;
        case LocationPermission.deniedForever:
          return LocationAccess.deniedForever;
        case LocationPermission.denied:
        case LocationPermission.unableToDetermine:
          return LocationAccess.denied;
      }
    } catch (_) {
      return LocationAccess.unavailable;
    }
  }

  static Future<LocationAccess> ensurePermission() async {
    try {
      if (!await Geolocator.isLocationServiceEnabled()) {
        return LocationAccess.serviceDisabled;
      }
      var permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }
      switch (permission) {
        case LocationPermission.whileInUse:
        case LocationPermission.always:
          return LocationAccess.granted;
        case LocationPermission.deniedForever:
          return LocationAccess.deniedForever;
        case LocationPermission.denied:
        case LocationPermission.unableToDetermine:
          return LocationAccess.denied;
      }
    } catch (_) {
      return LocationAccess.unavailable;
    }
  }

  static Future<bool> openSettings() async {
    try {
      return await Geolocator.openAppSettings();
    } catch (_) {
      return false;
    }
  }

  static Future<Position?> devicePosition() async {
    try {
      final access = await ensurePermission();
      if (access != LocationAccess.granted) return null;
      try {
        final last = await Geolocator.getLastKnownPosition();
        if (last != null) return last;
      } catch (_) {}
      return await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.low,
          timeLimit: Duration(seconds: 4),
        ),
      );
    } catch (_) {
      return null;
    }
  }
}
