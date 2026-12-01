import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'app_colors.dart';

class AppFontSize {
  AppFontSize._();

  static const caption = 10.0;
  static const micro = 11.0;
  static const small = 12.0;
  static const body = 13.0;
  static const bodyLarge = 14.0;
  static const medium = 15.0;
  static const base = 16.0;
  static const title = 18.0;
  static const display = 24.0;
  static const hero = 36.0;
}

class AppFontWeight {
  AppFontWeight._();

  static const regular = FontWeight.w400;
  static const medium = FontWeight.w500;
  static const semibold = FontWeight.w600;
  static const bold = FontWeight.w700;
  static const black = FontWeight.w900;
}

class AppTextStyles {
  AppTextStyles._();

  static final bodyMediumOnPrimary = GoogleFonts.plusJakartaSans(
    color: AppColors.textOnPrimary,
    fontSize: 14,
    height: 1.43,
    letterSpacing: 0.1,
  );

  static final roomCode = TextStyle(
    fontFamily: 'monospace',
    color: AppColors.textPrimary,
    fontSize: 12,
    fontWeight: FontWeight.w900,
    height: 1.33,
    letterSpacing: 0.6,
  );

  static final optionLetter = TextStyle(
    color: AppColors.textOnPrimary,
    fontWeight: FontWeight.w700,
    fontSize: 16,
    height: 1.2,
  );

  static final cardTitle = GoogleFonts.plusJakartaSans(
    color: AppColors.textPrimary,
    fontSize: 16,
    fontWeight: FontWeight.w700,
    height: 1.4,
  );

  static final hint = GoogleFonts.plusJakartaSans(
    color: AppColors.textMuted,
    fontSize: 16,
    fontWeight: FontWeight.w600,
    height: 1.4,
  );

  static final hintSmall = GoogleFonts.plusJakartaSans(
    color: AppColors.textSecondary,
    fontSize: 10,
    fontWeight: FontWeight.w400,
    height: 1.2,
    letterSpacing: 1,
  );

  static final code = TextStyle(
    fontFamily: 'monospace',
    color: AppColors.textPrimary,
    fontSize: 36,
    fontWeight: FontWeight.w900,
    letterSpacing: 4,
  );

  static final displayHero = GoogleFonts.montserrat(
    color: AppColors.textPrimary,
    fontSize: 36,
    fontWeight: FontWeight.w900,
    height: 1.17,
    letterSpacing: -0.4,
  );

  static final display1 = GoogleFonts.montserrat(
    color: AppColors.textPrimary,
    fontSize: 40,
    fontWeight: FontWeight.w800,
    height: 1.2,
    letterSpacing: -0.8,
  );

  static final homeGreeting = GoogleFonts.montserrat(
    color: AppColors.textPrimary,
    fontSize: 36,
    fontWeight: FontWeight.w800,
    height: 1.33,
    letterSpacing: -0.8,
  );

  static final displayTitle = GoogleFonts.montserrat(
    color: AppColors.textPrimary,
    fontSize: 36,
    fontWeight: FontWeight.w700,
    height: 1.2,
  );

  static final display2 = GoogleFonts.montserrat(
    color: AppColors.textPrimary,
    fontSize: 24,
    fontWeight: FontWeight.w800,
    height: 1.17,
    letterSpacing: -0.4,
  );

  static final heading1 = GoogleFonts.montserrat(
    color: AppColors.textPrimary,
    fontSize: 28,
    fontWeight: FontWeight.w700,
    height: 1.21,
  );

  static final heading2 = GoogleFonts.montserrat(
    color: AppColors.textPrimary,
    fontSize: 22,
    fontWeight: FontWeight.w700,
    height: 1.27,
  );

  static final heading3 = GoogleFonts.montserrat(
    color: AppColors.textPrimary,
    fontSize: 18,
    fontWeight: FontWeight.w700,
    height: 1.22,
  );

  static final heading5 = GoogleFonts.montserrat(
    color: AppColors.textPrimary,
    fontSize: 16,
    fontWeight: FontWeight.w700,
    height: 1.25,
  );

  static final heading6 = GoogleFonts.montserrat(
    color: AppColors.textPrimary,
    fontSize: 20,
    fontWeight: FontWeight.w700,
    height: 1.33,
  );

  static final statValueOnPrimary = GoogleFonts.montserrat(
    color: AppColors.textOnPrimary,
    fontSize: 24,
    fontWeight: FontWeight.w800,
    height: 1.17,
    letterSpacing: -0.4,
  );

  static final statLabelOnPrimary = GoogleFonts.plusJakartaSans(
    color: AppColors.textOnPrimary,
    fontSize: 12,
    fontWeight: FontWeight.w600,
    height: 1.33,
  );

  static final labelSmall = GoogleFonts.plusJakartaSans(
    color: AppColors.textSecondary,
    fontSize: 12,
    fontWeight: FontWeight.w500,
    height: 1.33,
  );

  static final homeStatLabelOnPrimary = GoogleFonts.plusJakartaSans(
    color: AppColors.onPrimaryMuted,
    fontSize: 12,
    fontWeight: FontWeight.w500,
    height: 1.33,
  );

  static final homeStatValue = GoogleFonts.montserrat(
    color: AppColors.textPrimary,
    fontSize: 20,
    fontWeight: FontWeight.w800,
    height: 1.2,
    letterSpacing: -0.4,
  );

  static final homeStatValueOnPrimary = GoogleFonts.montserrat(
    color: AppColors.onPrimaryMuted,
    fontSize: 20,
    fontWeight: FontWeight.w800,
    height: 1.2,
    letterSpacing: -0.4,
  );

  static final sectionLink = GoogleFonts.plusJakartaSans(
    color: AppColors.primary,
    fontSize: 16,
    fontWeight: FontWeight.w400,
    height: 1.5,
  );

  static final fontButtonAction = GoogleFonts.montserrat(
    color: AppColors.textOnPrimary,
    fontSize: 16,
    fontWeight: FontWeight.w700,
    height: 1.25,
  );

  static final bodyLarge = GoogleFonts.plusJakartaSans(
    color: AppColors.textPrimary,
    fontSize: 16,
    fontWeight: FontWeight.w500,
    height: 1.5,
  );

  static final bodyMedium = GoogleFonts.plusJakartaSans(
    color: AppColors.textPrimary,
    fontSize: 14,
    fontWeight: FontWeight.w500,
    height: 1.5,
  );

  static final body = GoogleFonts.plusJakartaSans(
    color: AppColors.textPrimary,
    fontSize: 14,
    fontWeight: FontWeight.w400,
    height: 1.5,
  );

  static final bodySmall = GoogleFonts.plusJakartaSans(
    color: AppColors.textSecondary,
    fontSize: 12,
    fontWeight: FontWeight.w500,
    height: 1.5,
  );

  static final bodyMeta = GoogleFonts.plusJakartaSans(
    color: AppColors.textSecondary,
    fontSize: 12,
    fontWeight: FontWeight.w600,
    height: 1.33,
  );

  static final bodyCaption = GoogleFonts.plusJakartaSans(
    color: AppColors.textSecondary,
    fontSize: 11,
    fontWeight: FontWeight.w500,
    height: 1.5,
  );

  static final quizGroupTitle = GoogleFonts.plusJakartaSans(
    color: AppColors.inkStrong,
    fontSize: 18,
    fontWeight: FontWeight.w600,
    height: 1.33,
  );

  static final metaMicro = GoogleFonts.plusJakartaSans(
    color: AppColors.textSecondary,
    fontSize: 11,
    fontWeight: FontWeight.w600,
    height: 1.27,
    letterSpacing: 0.33,
  );

  static final labelStrong = GoogleFonts.plusJakartaSans(
    color: AppColors.textPrimary,
    fontSize: 14,
    fontWeight: FontWeight.w700,
    height: 1.43,
  );

  static final labelStrongError = GoogleFonts.plusJakartaSans(
    color: AppColors.error,
    fontSize: 14,
    fontWeight: FontWeight.w700,
    height: 1.43,
  );

  static final labelStrongSmall = GoogleFonts.plusJakartaSans(
    color: AppColors.textPrimary,
    fontSize: 12,
    fontWeight: FontWeight.w700,
    height: 1.33,
  );

  static final labelStrongSmallOnPrimary = GoogleFonts.plusJakartaSans(
    color: AppColors.textOnPrimary,
    fontSize: 12,
    fontWeight: FontWeight.w700,
    height: 1.33,
  );

  static final buttonLarge = GoogleFonts.plusJakartaSans(
    color: AppColors.textOnPrimary,
    fontSize: 18,
    fontWeight: FontWeight.w700,
    height: 1.25,
  );

  static final button = GoogleFonts.plusJakartaSans(
    color: AppColors.textOnPrimary,
    fontSize: 16,
    fontWeight: FontWeight.w600,
    height: 1.25,
  );

  static final buttonSmall = GoogleFonts.plusJakartaSans(
    color: AppColors.primary,
    fontSize: 14,
    fontWeight: FontWeight.w600,
    height: 1.43,
  );

  static final accentLabel = GoogleFonts.plusJakartaSans(
    color: AppColors.primary,
    fontSize: 14,
    fontWeight: FontWeight.w700,
    height: 1.43,
  );

  static final accentCaption = GoogleFonts.plusJakartaSans(
    color: AppColors.primary,
    fontSize: 12,
    fontWeight: FontWeight.w700,
    height: 1.33,
    letterSpacing: 0.6,
  );

  static final metric = GoogleFonts.plusJakartaSans(
    color: AppColors.info,
    fontSize: 13,
    fontWeight: FontWeight.w500,
    height: 1.36,
  );

  static final metricStrong = GoogleFonts.plusJakartaSans(
    color: AppColors.primary,
    fontSize: 16,
    fontWeight: FontWeight.w700,
    height: 1.33,
    letterSpacing: 1.2,
  );

  static final brandWordmark = GoogleFonts.montserrat(
    color: AppColors.primary,
    fontSize: 32,
    fontWeight: FontWeight.w700,
    fontStyle: FontStyle.italic,
    height: 1.06,
    letterSpacing: -1.4,
  );

  static final heroTagline = GoogleFonts.plusJakartaSans(
    color: AppColors.primary,
    fontSize: 16,
    fontWeight: FontWeight.w400,
    height: 1.5,
  );

  static final authTitle = GoogleFonts.montserrat(
    color: AppColors.textPrimary,
    fontSize: 20,
    fontWeight: FontWeight.w700,
    height: 1.6,
    letterSpacing: -0.6,
  );

  static final fieldLabel = GoogleFonts.plusJakartaSans(
    color: AppColors.textSecondary,
    fontSize: 16,
    fontWeight: FontWeight.w700,
    height: 1.25,
  );

  static final fieldValue = GoogleFonts.plusJakartaSans(
    color: AppColors.textPrimary,
    fontSize: 16,
    fontWeight: FontWeight.w400,
  );

  static final fieldHint = GoogleFonts.plusJakartaSans(
    color: AppColors.fieldHint,
    fontSize: 16,
    fontWeight: FontWeight.w400,
  );

  static final quizFieldHint = GoogleFonts.montserrat(
    color: AppColors.fieldHint,
    fontSize: 16,
    fontWeight: FontWeight.w700,
    height: 1.4,
  );

  static final authAction = GoogleFonts.montserrat(
    color: AppColors.textOnPrimary,
    fontSize: 24,
    fontWeight: FontWeight.w700,
    height: 1.33,
    letterSpacing: -0.6,
  );

  static final bodySecondary = GoogleFonts.plusJakartaSans(
    color: AppColors.textSecondary,
    fontSize: 16,
    fontWeight: FontWeight.w400,
    height: 1.5,
  );

  static final termsLink = GoogleFonts.plusJakartaSans(
    color: AppColors.primary,
    fontSize: 16,
    fontWeight: FontWeight.w400,
    height: 1.5,
    decoration: TextDecoration.underline,
  );

  static final authFooterLink = GoogleFonts.plusJakartaSans(
    color: AppColors.primary,
    fontSize: 16,
    fontWeight: FontWeight.w700,
    height: 1.43,
  );

  static final profileAvatarInitials = GoogleFonts.montserrat(
    color: AppColors.primary,
    fontSize: AppFontSize.hero,
    fontWeight: FontWeight.w700,
    height: 1,
  );

  static final profileName = GoogleFonts.montserrat(
    color: AppColors.textPrimary,
    fontSize: 28,
    fontWeight: FontWeight.w700,
    height: 1.21,
    letterSpacing: -0.7,
  );

  static final profileLocation = GoogleFonts.plusJakartaSans(
    color: AppColors.locationInk,
    fontSize: 12,
    fontWeight: FontWeight.w600,
    height: 1.33,
  );

  static final profileStatValue = GoogleFonts.montserrat(
    color: AppColors.textPrimary,
    fontSize: 24,
    fontWeight: FontWeight.w700,
    height: 1.33,
  );

  static final profileStatValueAccent = GoogleFonts.montserrat(
    color: AppColors.primary,
    fontSize: 24,
    fontWeight: FontWeight.w700,
    height: 1.33,
  );

  static final settingSubtitle = GoogleFonts.plusJakartaSans(
    color: AppColors.textSecondary,
    fontSize: 12,
    fontWeight: FontWeight.w400,
    height: 1.33,
  );

  static final rankingTitle = GoogleFonts.montserrat(
    color: AppColors.textPrimary,
    fontSize: 24,
    fontWeight: FontWeight.w700,
    height: 1.42,
  );

  static final rankingTopHeading = GoogleFonts.montserrat(
    color: AppColors.brandIndigo,
    fontSize: 24,
    fontWeight: FontWeight.w700,
    height: 1.33,
  );

  static final rankingSectionHeading = GoogleFonts.montserrat(
    color: AppColors.textPrimary,
    fontSize: 18,
    fontWeight: FontWeight.w700,
    height: 1.5,
  );

  static final rankingBadge = GoogleFonts.montserrat(
    color: AppColors.textOnPrimary,
    fontSize: 9,
    fontWeight: FontWeight.w700,
  );
}
