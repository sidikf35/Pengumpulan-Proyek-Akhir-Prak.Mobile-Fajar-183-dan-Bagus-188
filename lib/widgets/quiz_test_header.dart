import 'package:flutter/material.dart';

import '../helpers/format.dart';
import '../theme/app_theme.dart';

class QuizTestHeader extends StatelessWidget {
  final String title;
  final int currentIndex;
  final int totalQuestions;
  final int maxScore;
  final int totalScore;
  final bool isHost;
  final EdgeInsetsGeometry? padding;

  const QuizTestHeader({
    super.key,
    this.title = '',
    required this.currentIndex,
    required this.totalQuestions,
    this.maxScore = 0,
    this.totalScore = 0,
    this.isHost = false,
    this.padding,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: padding ??
          const EdgeInsets.only(
            top: AppSpacing.space2,
            bottom: AppSpacing.space6,
          ),
      child: Row(
        children: [
          Text(
            'SOAL ${currentIndex + 1} DARI $totalQuestions',
            style: AppTextStyles.bodyCaption.copyWith(
              color: AppColors.primaryDark,
              fontWeight: AppFontWeight.bold,
            ),
          ),
          const Spacer(),
          Text(
            isHost ? 'Leader Round Standings' : '${formatPoints(totalScore)} Pts',
            style: AppTextStyles.bodyCaption.copyWith(
              color: AppColors.textSecondary,
              fontWeight: AppFontWeight.semibold,
            ),
          ),
        ],
      ),
    );
  }
}
