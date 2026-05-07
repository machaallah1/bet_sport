import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../config/theme/app_colors.dart';
import '../../config/theme/app_text_styles.dart';
import '../../models/match_model.dart';
import '../../providers/bet_slip_provider.dart';

class OddsButton extends StatelessWidget {
  final String label;
  final double cote;
  final MatchModel match;
  final String marche;
  final String choix;

  const OddsButton({
    super.key,
    required this.label,
    required this.cote,
    required this.match,
    required this.marche,
    required this.choix,
  });

  @override
  Widget build(BuildContext context) {
    return Consumer<BetSlipProvider>(
      builder: (context, betSlip, _) {
        final isSelected = betSlip.getSelectionChoix(match.id) == choix;

        return GestureDetector(
          onTap: () {
            if (isSelected) {
              betSlip.retirerSelection(match.id);
            } else {
              betSlip.ajouterSelection(
                match: match,
                marche: marche,
                choix: choix,
                cote: cote,
              );
            }
          },
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            decoration: BoxDecoration(
              color: isSelected
                  ? AppColors.primary.withValues(alpha: 0.2)
                  : AppColors.surfaceLight,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(
                color: isSelected ? AppColors.primary : AppColors.cardBorder,
                width: isSelected ? 1.5 : 0.5,
              ),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  label,
                  style: AppTextStyles.labelSmall.copyWith(
                    color: isSelected
                        ? AppColors.primary
                        : AppColors.textMuted,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  cote.toStringAsFixed(2),
                  style: AppTextStyles.oddsSmall.copyWith(
                    color: isSelected ? AppColors.primary : AppColors.accent,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
