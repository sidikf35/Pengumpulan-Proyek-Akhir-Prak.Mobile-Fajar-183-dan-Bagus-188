enum IndonesiaTimeZone {
  wib('WIB', 7, 'Waktu Indonesia Barat (UTC+7)'),
  wita('WITA', 8, 'Waktu Indonesia Tengah (UTC+8)'),
  wit('WIT', 9, 'Waktu Indonesia Timur (UTC+9)'),
  utc('UTC', 0, 'Coordinated Universal Time (UTC+0)');

  const IndonesiaTimeZone(this.code, this.offsetHours, this.description);

  final String code;
  final int offsetHours;
  final String description;

  DateTime applyTo(DateTime utc) {
    return utc.toUtc().add(Duration(hours: offsetHours));
  }

  static IndonesiaTimeZone fromName(String? name) {
    return IndonesiaTimeZone.values.firstWhere(
      (zone) => zone.name == name,
      orElse: () => IndonesiaTimeZone.wib,
    );
  }
}
