import '../../helpers/json.dart';
import '../../models/points.dart';
import 'api_client.dart';

class PointsService {
  PointsService._(this._api);

  PointsService.withApi(this._api);

  static final PointsService instance = PointsService._(ApiClient.instance);

  final ApiClient _api;

  Future<PointsResponse> fetchPointsDetail({required String token}) async {
    final response = await _api.get('/api/me/points', token: token);
    final data = ApiClient.decode(response);
    if (response.statusCode != 200) {
      throw ApiException(
        ApiClient.message(data, statusCode: response.statusCode),
        statusCode: response.statusCode,
      );
    }
    return PointsResponse.fromJson(jsonMap(data));
  }

  Future<int> fetchPoints({required String token}) async {
    final detail = await fetchPointsDetail(token: token);
    return detail.points;
  }
}

