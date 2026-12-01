import 'package:flutter/material.dart';

import 'app_colors.dart';

class AppGradients {
  AppGradients._();

  static const heroGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [AppColors.quizAction, AppColors.primary],
  );

  static const solidHero = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [AppColors.primary, AppColors.primary],
  );

  static const authHero = LinearGradient(
    begin: Alignment(0.14, -0.14),
    end: Alignment(0.86, 1.14),
    colors: [AppColors.primary, AppColors.gradientEnd],
  );

  static const homeStatHighlight = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [AppColors.primary, AppColors.quizAction],
  );

  static const action = LinearGradient(
    begin: Alignment(0, 0.5),
    end: Alignment(1, 0.5),
    colors: [AppColors.primary, AppColors.gradientEnd],
  );

  static const rewardHero = LinearGradient(
    begin: Alignment(0.31, -0.31),
    end: Alignment(0.69, 1.31),
    colors: [AppColors.primary, AppColors.quizAction, AppColors.gradientEnd],
  );

  static const toggleActive = LinearGradient(
    begin: Alignment(0.5, -0.0),
    end: Alignment(0.5, 1.0),
    colors: [AppColors.primary, AppColors.gradientEnd],
  );

  static const medalGold = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [AppColors.medalGoldStart, AppColors.medalGoldEnd],
  );

  static const medalSilver = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [AppColors.medalSilverStart, AppColors.medalSilverEnd],
  );

  static const medalBronze = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [AppColors.medalBronzeStart, AppColors.medalBronzeEnd],
  );
}
