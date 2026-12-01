import '../helpers/json.dart';
import 'room.dart';

class RoomVerifyResult {
  final String token;
  final Room room;

  const RoomVerifyResult({required this.token, required this.room});

  factory RoomVerifyResult.fromJson(Map<String, dynamic> json) {
    return RoomVerifyResult(
      token: jsonString(json['token']),
      room: Room.fromJson(jsonMap(json['room'])),
    );
  }
}
