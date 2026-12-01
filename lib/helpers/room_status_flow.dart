library;

import 'package:flutter/material.dart';

class RoomStatusFlow {
  RoomStatusFlow._();

  static const List<String> order = ['waiting', 'open', 'in-Game', 'ended'];

  static String? next(String status) {
    final idx = order.indexOf(status);
    if (idx < 0 || idx >= order.length - 1) return null;
    return order[idx + 1];
  }

  static (String, IconData) publishMeta(String? next) {
    switch (next) {
      case 'open':
        return ('Publish', Icons.rocket_launch_outlined);
      case 'in-Game':
        return ('Mulai Game', Icons.play_circle_outline);
      case 'ended':
        return ('Akhiri', Icons.flag_outlined);
      default:
        return ('Selesai', Icons.check_circle_outline);
    }
  }

  static String label(String status) {
    switch (status) {
      case 'waiting':
        return 'Menunggu host';
      case 'open':
        return 'Siap dimulai';
      case 'in-Game':
        return 'Kuis berlangsung';
      case 'ended':
        return 'Room selesai';
      default:
        return 'Menunggu host';
    }
  }
}
