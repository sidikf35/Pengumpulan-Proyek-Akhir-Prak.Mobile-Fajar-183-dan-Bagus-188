import 'package:flutter/foundation.dart';

import '../models/room.dart';

class ActiveRoomService extends ChangeNotifier {
  ActiveRoomService._();
  static final ActiveRoomService instance = ActiveRoomService._();

  Room? _room;
  String? _roomToken;
  String? _loginToken;

  Room? get room => _room;
  bool get hasRoom => _room != null;

  String? get roomToken => _roomToken;

  String? get loginToken => _loginToken;

  bool get hasRoomSession =>
      _room != null && _roomToken != null && _loginToken != null;

  void set(Room room, {String? roomToken, String? loginToken}) {
    _room = room;
    _roomToken = roomToken;
    _loginToken = loginToken;
    notifyListeners();
  }

  void updateRoom(Room room) {
    if (_room == null) return;
    _room = room;
    notifyListeners();
  }

  void clear() {
    if (_room == null && _roomToken == null && _loginToken == null) return;
    _room = null;
    _roomToken = null;
    _loginToken = null;
    notifyListeners();
  }
}
