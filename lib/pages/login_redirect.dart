import 'package:flutter/material.dart';

import 'login_page.dart';

class LoginRedirect {
  LoginRedirect._();

  static void go(BuildContext context) {
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(builder: (_) => const LoginPage()),
      (route) => false,
    );
  }
}
