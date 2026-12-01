class RoomRoster {
  RoomRoster._();

  static Set<String> merge(Iterable<String> names, String self) {
    final roster = <String>{};

    for (final name in names) {
      final trimmed = name.trim();
      if (trimmed.isEmpty) continue;
      roster.add(trimmed);
    }

    final own = self.trim();
    if (own.isNotEmpty) roster.add(own);

    return roster;
  }
}
