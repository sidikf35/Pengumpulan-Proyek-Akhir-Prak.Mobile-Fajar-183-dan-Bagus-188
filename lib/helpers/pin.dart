library;

class Pin {
  Pin._();

  static const int length = 6;
  static final RegExp _complete = RegExp(r'^\d{6}$');
  static final RegExp _partial = RegExp(r'^\d{1,5}$');

  static bool isComplete(String value) => _complete.hasMatch(value.trim());

  static int? progress(String value) {
    final query = value.trim();
    return _partial.hasMatch(query) ? query.length : null;
  }
}
