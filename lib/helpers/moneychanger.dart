library;

const Map<String, double> _ratesToIdr = <String, double>{
  'IDR': 1,
  'USD': 16300,
  'EUR': 17800,
  'SGD': 12100,
  'MYR': 3700,
  'JPY': 105,
  'GBP': 20700,
  'AUD': 10700,
  'CNY': 2250,
};

const Map<String, String> _symbols = <String, String>{
  'IDR': 'Rp',
  'USD': r'$',
  'EUR': '€',
  'SGD': r'S$',
  'MYR': 'RM',
  'JPY': '¥',
  'GBP': '£',
  'AUD': r'A$',
  'CNY': 'CN¥',
};

const Map<String, int> _decimals = <String, int>{
  'IDR': 0,
  'USD': 2,
  'EUR': 2,
  'SGD': 2,
  'MYR': 2,
  'JPY': 0,
  'GBP': 2,
  'AUD': 2,
  'CNY': 2,
};

List<String> get supportedCurrencies => List.unmodifiable(_ratesToIdr.keys);

String _normalize(String code) {
  final upper = code.trim().toUpperCase();
  return upper == 'RP' ? 'IDR' : upper;
}

double _rateFor(String code) {
  final normalized = _normalize(code);
  final rate = _ratesToIdr[normalized];
  if (rate == null) {
    throw ArgumentError.value(code, 'currency', 'Mata uang tidak didukung');
  }
  return rate;
}

double convertMoney(double value, String from, String to) {
  final fromRate = _rateFor(from);
  final toRate = _rateFor(to);
  return value * fromRate / toRate;
}

String formatMoney(num value, String currently, [String? future]) {
  final target =
      (future != null && future.trim().isNotEmpty) ? future : currently;
  final fromNorm = _normalize(currently);
  final toNorm = _normalize(target);

  final valDouble = value.toDouble();
  final converted = (fromNorm == toNorm)
      ? valDouble
      : convertMoney(valDouble, fromNorm, toNorm);

  final decimals = _decimals[toNorm] ?? 2;
  final negative = converted < 0;
  final fixed = converted.abs().toStringAsFixed(decimals);
  final parts = fixed.split('.');
  final digits = parts[0];
  final buffer = StringBuffer();
  for (var i = 0; i < digits.length; i++) {
    if (i > 0 && (digits.length - i) % 3 == 0) buffer.write('.');
    buffer.write(digits[i]);
  }
  final grouped = parts.length > 1 && decimals > 0
      ? '$buffer,${parts[1]}'
      : buffer.toString();
  final symbol = _symbols[toNorm] ?? toNorm;
  return '${negative ? '-' : ''}$symbol $grouped';
}
