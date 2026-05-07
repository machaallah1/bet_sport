import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../config/theme/app_colors.dart';
import '../../config/theme/app_text_styles.dart';
import '../../models/match_model.dart';
import 'live_indicator.dart';
import 'odds_button.dart';

class MatchCard extends StatelessWidget {
  final MatchModel match;
  final bool showOdds;
  final bool compact;

  const MatchCard({
    super.key,
    required this.match,
    this.showOdds = true,
    this.compact = false,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => context.push('/match/${match.id}'),
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          gradient: AppColors.cardGradient,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: match.estEnDirect
                ? AppColors.liveRed.withValues(alpha: 0.3)
                : AppColors.cardBorder,
            width: match.estEnDirect ? 1 : 0.5,
          ),
          boxShadow: match.estEnDirect
              ? [
                  BoxShadow(
                    color: AppColors.liveRed.withValues(alpha: 0.1),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  ),
                ]
              : null,
        ),
        child: Column(
          children: [
            // En-tête : Ligue + Status
            Row(
              children: [
                Text(
                  '${match.ligue.drapeau} ${match.ligue.nom}',
                  style: AppTextStyles.labelSmall,
                ),
                const Spacer(),
                if (match.estEnDirect) ...[
                  const LiveIndicator(size: 6),
                  const SizedBox(width: 6),
                  Text(
                    "${match.minute}'",
                    style: GoogleFonts.poppins(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: AppColors.liveRed,
                    ),
                  ),
                ] else if (match.status == MatchStatus.aVenir) ...[
                  Icon(Icons.access_time, size: 14, color: AppColors.textMuted),
                  const SizedBox(width: 4),
                  Text(
                    _formatHeure(match.dateMatch),
                    style: AppTextStyles.labelSmall,
                  ),
                ] else ...[
                  Text(
                    match.status.label,
                    style: AppTextStyles.labelSmall.copyWith(
                      color: AppColors.textMuted,
                    ),
                  ),
                ],
              ],
            ),
            const SizedBox(height: 14),

            // Équipes et Score
            Row(
              children: [
                // Équipe domicile
                Expanded(
                  flex: 3,
                  child: Column(
                    children: [
                      Text(
                        match.logoDomicile,
                        style: const TextStyle(fontSize: 28),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        match.equipeDomicile,
                        style: AppTextStyles.bodySmall.copyWith(
                          color: AppColors.textPrimary,
                          fontWeight: FontWeight.w500,
                        ),
                        textAlign: TextAlign.center,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),

                // Score
                Expanded(
                  flex: 2,
                  child: match.status != MatchStatus.aVenir
                      ? Column(
                          children: [
                            Text(
                              match.score,
                              style: GoogleFonts.poppins(
                                fontSize: 28,
                                fontWeight: FontWeight.w700,
                                color: AppColors.textPrimary,
                              ),
                            ),
                            if (match.estEnDirect)
                              Container(
                                margin: const EdgeInsets.only(top: 4),
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 8,
                                  vertical: 2,
                                ),
                                decoration: BoxDecoration(
                                  color: AppColors.liveRed.withValues(alpha: 0.15),
                                  borderRadius: BorderRadius.circular(6),
                                ),
                                child: Text(
                                  "${match.minute}'",
                                  style: GoogleFonts.poppins(
                                    fontSize: 11,
                                    fontWeight: FontWeight.w600,
                                    color: AppColors.liveRed,
                                  ),
                                ),
                              ),
                          ],
                        )
                      : Text(
                          'VS',
                          style: GoogleFonts.poppins(
                            fontSize: 20,
                            fontWeight: FontWeight.w700,
                            color: AppColors.textMuted,
                          ),
                        ),
                ),

                // Équipe extérieur
                Expanded(
                  flex: 3,
                  child: Column(
                    children: [
                      Text(
                        match.logoExterieur,
                        style: const TextStyle(fontSize: 28),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        match.equipeExterieur,
                        style: AppTextStyles.bodySmall.copyWith(
                          color: AppColors.textPrimary,
                          fontWeight: FontWeight.w500,
                        ),
                        textAlign: TextAlign.center,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
              ],
            ),

            // Cotes
            if (showOdds && match.status != MatchStatus.termine) ...[
              const SizedBox(height: 14),
              Container(
                height: 0.5,
                color: AppColors.cardBorder,
              ),
              const SizedBox(height: 14),
              Row(
                children: [
                  Expanded(
                    child: OddsButton(
                      label: '1',
                      cote: match.cotes.domicile,
                      match: match,
                      marche: '1X2',
                      choix: 'Domicile',
                    ),
                  ),
                  const SizedBox(width: 8),
                  if (match.cotes.nul > 0)
                    Expanded(
                      child: OddsButton(
                        label: 'X',
                        cote: match.cotes.nul,
                        match: match,
                        marche: '1X2',
                        choix: 'Nul',
                      ),
                    ),
                  if (match.cotes.nul > 0) const SizedBox(width: 8),
                  Expanded(
                    child: OddsButton(
                      label: '2',
                      cote: match.cotes.exterieur,
                      match: match,
                      marche: '1X2',
                      choix: 'Extérieur',
                    ),
                  ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }

  String _formatHeure(DateTime date) {
    return '${date.hour.toString().padLeft(2, '0')}:${date.minute.toString().padLeft(2, '0')}';
  }
}
