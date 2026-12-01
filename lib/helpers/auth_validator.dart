library;

class AuthValidator {
  AuthValidator._();

  static String? login({required String username, required String password}) {
    if (username.trim().isEmpty || password.isEmpty) {
      return 'Username dan password wajib diisi';
    }
    return null;
  }

  static String? register({
    required String nama,
    required String username,
    required String sekolah,
    required String tanggalLahir,
    required String password,
    required String confirmPassword,
  }) {
    if (nama.trim().isEmpty ||
        username.trim().isEmpty ||
        sekolah.trim().isEmpty ||
        tanggalLahir.trim().isEmpty ||
        password.isEmpty ||
        confirmPassword.isEmpty) {
      return 'Semua field wajib diisi';
    }
    if (password != confirmPassword) {
      return 'Password tidak cocok';
    }
    return null;
  }
}
