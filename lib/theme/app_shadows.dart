import 'package:flutter/material.dart';

import 'app_colors.dart';

class AppShadows {
  AppShadows._();

  static const card = <BoxShadow>[
    BoxShadow(
      color: AppColors.shadowBlack10,
      blurRadius: 8,
      offset: Offset(0, 2),
    ),
  ];

  static const raised = <BoxShadow>[
    BoxShadow(
      color: AppColors.shadowBlack08,
      blurRadius: 16,
      offset: Offset(0, 4),
    ),
  ];

  static const hairlineTight = <BoxShadow>[
    BoxShadow(
      color: AppColors.shadowBlack05,
      blurRadius: 2,
      offset: Offset(0, 1),
    ),
  ];

  static const hairline = <BoxShadow>[
    BoxShadow(
      color: AppColors.shadowBlack05,
      blurRadius: 4,
      offset: Offset(0, 2),
    ),
  ];

  static const subtle = <BoxShadow>[
    BoxShadow(
      color: AppColors.shadowBlack06,
      blurRadius: 4,
      offset: Offset(0, 2),
    ),
  ];

  static const softLift = <BoxShadow>[
    BoxShadow(
      color: AppColors.shadowBlack06,
      blurRadius: 0,
      offset: Offset(0, 8),
    ),
  ];

  static const hairlineWide = <BoxShadow>[
    BoxShadow(
      color: AppColors.shadowBlack06,
      blurRadius: 20,
      offset: Offset(0, 8),
    ),
  ];

  static const layeredCard = <BoxShadow>[
    BoxShadow(
      color: AppColors.shadowBlack10,
      blurRadius: 4,
      offset: Offset(0, 2),
      spreadRadius: -2,
    ),
    BoxShadow(
      color: AppColors.shadowBlack10,
      blurRadius: 6,
      offset: Offset(0, 4),
      spreadRadius: -1,
    ),
  ];

  static const quizCard = <BoxShadow>[
    BoxShadow(
      color: AppColors.shadowIndigo06,
      blurRadius: 18,
      offset: Offset(0, 4),
      spreadRadius: -2,
    ),
  ];

  static const pillButton = <BoxShadow>[
    BoxShadow(
      color: AppColors.shadowBlack10,
      blurRadius: 10,
      offset: Offset(0, 8),
      spreadRadius: -6,
    ),
    BoxShadow(
      color: AppColors.shadowBlack10,
      blurRadius: 25,
      offset: Offset(0, 20),
      spreadRadius: -5,
    ),
  ];

  static const brandGlow = <BoxShadow>[
    BoxShadow(
      color: AppColors.shadowIndigo08,
      blurRadius: 24,
      offset: Offset(0, 10),
    ),
  ];

  static const softCard = <BoxShadow>[
    BoxShadow(
      color: AppColors.shadowBlack10,
      blurRadius: 6,
      offset: Offset(0, 4),
      spreadRadius: -4,
    ),
    BoxShadow(
      color: AppColors.shadowBlack10,
      blurRadius: 15,
      offset: Offset(0, 10),
      spreadRadius: -3,
    ),
  ];

  static const floating = <BoxShadow>[
    BoxShadow(
      color: AppColors.shadowBlack20,
      blurRadius: 16,
      offset: Offset(0, 6),
    ),
  ];

  static const navBar = <BoxShadow>[
    BoxShadow(
      color: AppColors.shadowBlack20,
      blurRadius: 2,
      offset: Offset(0, 1),
      spreadRadius: 0,
    ),
  ];

  static const homeQuizCard = <BoxShadow>[
    BoxShadow(
      color: AppColors.shadowIndigo20,
      blurRadius: 0,
      offset: Offset(0, 8),
    ),
  ];

  static const action = <BoxShadow>[
    BoxShadow(
      color: AppColors.shadowIndigo20,
      blurRadius: 0,
      offset: Offset(0, 4),
    ),
  ];

  static const authCard = <BoxShadow>[
    BoxShadow(
      color: AppColors.shadowBlack20,
      blurRadius: 40,
      offset: Offset(0, 12),
    ),
  ];

  static const inset = <BoxShadow>[
    BoxShadow(
      color: AppColors.shadowBlack06,
      blurRadius: 4,
      offset: Offset(0, 2),
      spreadRadius: -2,
    ),
  ];

  static const avatarGlow = <BoxShadow>[
    BoxShadow(
      color: AppColors.shadowIndigo18,
      blurRadius: 20,
      offset: Offset(0, 8),
    ),
  ];

  static const navBarUp = <BoxShadow>[
    BoxShadow(
      color: AppColors.shadowBlack05,
      blurRadius: 12,
      offset: Offset(0, -2),
    ),
  ];

  static const rewardCard = <BoxShadow>[
    BoxShadow(
      color: AppColors.shadowBlack20,
      blurRadius: 40,
      offset: Offset(0, 12),
    ),
  ];

  static const rewardHistory = <BoxShadow>[
    BoxShadow(
      color: AppColors.shadowBlack20,
      blurRadius: 2,
      offset: Offset(0, 1),
    ),
  ];

  static const rewardAction = <BoxShadow>[
    BoxShadow(
      color: AppColors.shadowViolet30,
      blurRadius: 0,
      offset: Offset(0, 8),
    ),
  ];
}
