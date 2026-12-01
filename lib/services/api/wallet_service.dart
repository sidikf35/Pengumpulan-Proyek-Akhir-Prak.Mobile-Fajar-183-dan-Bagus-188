import 'package:http/http.dart' as http;
import '../../helpers/json.dart';
import '../../models/wallet.dart';
import 'api_client.dart';

class WalletService {
  WalletService._(this._api);

  WalletService.withApi(this._api);

  static final WalletService instance = WalletService._(ApiClient.instance);

  final ApiClient _api;
  Future<WalletClaimResult> claim({
    required String token,
    String? userId,
    int pointsToClaim = 0,
    double? rupiahValue,
  }) async {
    final body = <String, dynamic>{
      if (userId != null && userId.isNotEmpty) 'user_id': userId,
      'points_to_claim': pointsToClaim,
      'rupiah_value': ?rupiahValue,
    };

    final response = await _api.post(
      '/api/wallet/claim',
      token: token,
      body: body,
    );

    final data = ApiClient.decode(response);
    if (response.statusCode != 200) {
      throw ApiException(
        ApiClient.message(data, statusCode: response.statusCode),
        statusCode: response.statusCode,
      );
    }

    return WalletClaimResult.fromJson(jsonMap(data));
  }

  Future<WalletResponse> fetchMyWallet({
    required String token,
    String? user,
  }) async {
    http.Response response;
    try {
      response = await _api.get(
        '/api/me/wallet',
        token: token,
      );
    } catch (_) {
      if (user != null && user.isNotEmpty) {
        response = await _api.get(
          '/api/wallet/${Uri.encodeComponent(user)}',
          token: token,
        );
      } else {
        rethrow;
      }
    }

    if (response.statusCode == 404 && user != null && user.isNotEmpty) {
      response = await _api.get(
        '/api/wallet/${Uri.encodeComponent(user)}',
        token: token,
      );
    }

    final data = ApiClient.decode(response);
    if (response.statusCode != 200) {
      throw ApiException(
        ApiClient.message(data, statusCode: response.statusCode),
        statusCode: response.statusCode,
      );
    }

    return WalletResponse.fromJson(jsonMap(data));
  }

  Future<WalletResponse> fetchWallet({
    required String token,
    String? user,
  }) async {
    return fetchMyWallet(token: token, user: user);
  }

}

