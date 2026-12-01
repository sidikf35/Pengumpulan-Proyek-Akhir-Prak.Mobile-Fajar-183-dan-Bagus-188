String formatRegionLabel(String raw, {String separator = '-'}) {
  if (raw.trim().isEmpty) return '';

  final tokens = raw
      .split(separator)
      .map((token) => token.trim())
      .where((token) => token.isNotEmpty)
      .where((token) => !_administrativeWords.contains(token.toLowerCase()));

  return tokens.map(_capitalizeToken).join(' ');
}

const _administrativeWords = <String>{
  'desa',
  'kecamatan',
  'kelurahan',
  'kabupaten',
  'kota',
  'provinsi',
};

String _capitalizeToken(String token) {
  if (token.length <= 3) return token.toUpperCase();
  return token[0].toUpperCase() + token.substring(1);
}
