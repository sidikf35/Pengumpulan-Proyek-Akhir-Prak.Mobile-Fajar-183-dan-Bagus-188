import 'package:flutter/material.dart';

class AppIconSize {
  AppIconSize._();

  static const micro = 12.0;
  static const xs = 14.0;
  static const body = 18.0;
  static const sm = 16.0;
  static const md = 20.0;
  static const lg = 24.0;
  static const xl = 28.0;
  static const xxl = 32.0;
  static const hero = 48.0;
  static const illustration = 56.0;
  static const display = 80.0;
}

class AppBorderWidth {
  AppBorderWidth._();

  static const hairline = 1.0;
  static const thin = 1.5;
  static const regular = 2.0;
  static const heavy = 4.0;
}

class AppElevation {
  AppElevation._();

  static const none = 0.0;
  static const hairline = 1.0;
  static const subtle = 2.0;
  static const medium = 3.0;
  static const raised = 8.0;
}

class AppRadius {
  AppRadius._();

  static const sm = BorderRadius.all(Radius.circular(8));
  static const md = BorderRadius.all(Radius.circular(12));
  static const lg = BorderRadius.all(Radius.circular(16));
  static const xl = BorderRadius.all(Radius.circular(24));
  static const xxl = BorderRadius.all(Radius.circular(32));
  static const pill = BorderRadius.all(Radius.circular(999));

  static const podiumTop = BorderRadius.only(
    topLeft: Radius.circular(32),
    topRight: Radius.circular(32),
  );

  static const sheet = BorderRadius.vertical(top: Radius.circular(24));

  static const rewardHistory = BorderRadius.all(Radius.circular(48));

  static const authHero = BorderRadius.only(
    bottomLeft: Radius.circular(32),
    bottomRight: Radius.circular(32),
  );

  static const authCard = BorderRadius.only(
    topLeft: Radius.circular(36),
    topRight: Radius.circular(36),
    bottomLeft: Radius.circular(28),
    bottomRight: Radius.circular(28),
  );

  static const authAction = BorderRadius.all(Radius.circular(48));

  static const checkbox = BorderRadius.all(Radius.circular(2.5));
}

class AppSizes {
  AppSizes._();

  static const backButton = 36.0;

  static const avatar = 56.0;

  static const emptySlot = 64.0;

  static const statusDot = 16.0;

  static const heroCard = 350.0;

  static const authHero = 320.0;

  static const authHeroTop = 70.0;

  static const authPageMinHeight = 780.0;

  static const termsCheckbox = 13.0;

  static const authBiometric = 64.0;

  static const homeStatIcon = 36.0;

  static const homeQuizCover = 192.0;

  static const homeQuizIconBox = 80.0;

  static const homeActionHeight = 56.0;

  static const profileCard = 390.0;

  static const profileAvatar = 96.0;

  static const profileToggleWidth = 56.0;
  static const profileToggleHeight = 32.0;
  static const profileToggleKnob = 24.0;

  static const sheetHandleWidth = 40.0;
  static const sheetHandleHeight = 4.0;

  static const podiumFirstAvatar = 96.0;
  static const podiumOtherAvatar = 64.0;
  static const podiumFirstBadge = 40.0;
  static const podiumOtherBadge = 32.0;
  static const podiumFirstHeight = 136.0;
  static const podiumSecondHeight = 104.0;
  static const podiumThirdHeight = 72.0;
  static const podiumRowHeight = 320.0;
  static const podiumNameWidth = 90.0;
}
