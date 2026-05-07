import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../../config/theme/app_colors.dart';
import '../../config/theme/app_text_styles.dart';
import '../../models/match_model.dart';
import '../../providers/match_provider.dart';
import '../../widgets/match/live_indicator.dart';
import '../../widgets/match/odds_button.dart';

class MatchDetailScreen extends StatelessWidget {
  final String matchId;
  const MatchDetailScreen({super.key, required this.matchId});

  @override
  Widget build(BuildContext context) {
    return Consumer<MatchProvider>(
      builder: (context, matchProv, _) {
        final match = matchProv.getMatchById(matchId);
        if (match == null) {
          return Scaffold(body: Center(child: Text('Match introuvable', style: AppTextStyles.body)));
        }
        return Scaffold(
          body: Container(
            decoration: const BoxDecoration(gradient: AppColors.backgroundGradient),
            child: SafeArea(
              child: SingleChildScrollView(
                child: Column(children: [
                  _buildAppBar(context, match),
                  _buildScoreHeader(match),
                  const SizedBox(height: 24),
                  _buildMarketSection('Résultat (1X2)', _build1X2(match), match),
                  if (match.cotes.plus2_5 != null) _buildMarketSection('Over / Under', _buildOverUnder(match), match),
                  if (match.cotes.btsOui != null) _buildMarketSection('Les deux marquent', _buildBTS(match), match),
                  const SizedBox(height: 80),
                ]),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildAppBar(BuildContext context, MatchModel match) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
      child: Row(children: [
        IconButton(icon: const Icon(Icons.arrow_back_ios, color: Colors.white), onPressed: () => Navigator.pop(context)),
        Expanded(child: Center(child: Text('${match.ligue.drapeau} ${match.ligue.nom}', style: AppTextStyles.bodyMedium))),
        const SizedBox(width: 48),
      ]),
    );
  }

  Widget _buildScoreHeader(MatchModel match) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: AppColors.cardGradient,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: match.estEnDirect ? AppColors.liveRed.withValues(alpha: 0.3) : AppColors.cardBorder),
      ),
      child: Column(children: [
        if (match.estEnDirect) ...[const LiveIndicator(), const SizedBox(height: 12)],
        Row(children: [
          Expanded(child: Column(children: [
            Text(match.logoDomicile, style: const TextStyle(fontSize: 40)),
            const SizedBox(height: 8),
            Text(match.equipeDomicile, style: AppTextStyles.bodyMedium, textAlign: TextAlign.center),
          ])),
          Column(children: [
            if (match.status != MatchStatus.aVenir) ...[
              Text(match.score, style: GoogleFonts.poppins(fontSize: 36, fontWeight: FontWeight.w700, color: Colors.white)),
              if (match.estEnDirect) Text("${match.minute}'", style: GoogleFonts.poppins(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.liveRed)),
            ] else
              Text('VS', style: GoogleFonts.poppins(fontSize: 28, fontWeight: FontWeight.w700, color: AppColors.textMuted)),
            const SizedBox(height: 4),
            Text(match.status.label, style: AppTextStyles.labelSmall),
          ]),
          Expanded(child: Column(children: [
            Text(match.logoExterieur, style: const TextStyle(fontSize: 40)),
            const SizedBox(height: 8),
            Text(match.equipeExterieur, style: AppTextStyles.bodyMedium, textAlign: TextAlign.center),
          ])),
        ]),
      ]),
    );
  }

  Widget _buildMarketSection(String title, Widget content, MatchModel match) {
    if (match.status == MatchStatus.termine) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.cardDark, borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.cardBorder, width: 0.5),
        ),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(title, style: AppTextStyles.bodyMedium.copyWith(color: AppColors.textSecondary)),
          const SizedBox(height: 12),
          content,
        ]),
      ),
    );
  }

  Widget _build1X2(MatchModel match) {
    return Row(children: [
      Expanded(child: OddsButton(label: '1 - ${match.equipeDomicile}', cote: match.cotes.domicile, match: match, marche: '1X2', choix: 'Domicile')),
      if (match.cotes.nul > 0) ...[const SizedBox(width: 8), Expanded(child: OddsButton(label: 'X - Nul', cote: match.cotes.nul, match: match, marche: '1X2', choix: 'Nul'))],
      const SizedBox(width: 8),
      Expanded(child: OddsButton(label: '2 - ${match.equipeExterieur}', cote: match.cotes.exterieur, match: match, marche: '1X2', choix: 'Extérieur')),
    ]);
  }

  Widget _buildOverUnder(MatchModel match) {
    return Column(children: [
      Row(children: [
        Expanded(child: OddsButton(label: 'Plus 2.5', cote: match.cotes.plus2_5!, match: match, marche: 'O/U', choix: '+2.5')),
        const SizedBox(width: 8),
        Expanded(child: OddsButton(label: 'Moins 2.5', cote: match.cotes.moins2_5!, match: match, marche: 'O/U', choix: '-2.5')),
      ]),
    ]);
  }

  Widget _buildBTS(MatchModel match) {
    return Row(children: [
      Expanded(child: OddsButton(label: 'Oui', cote: match.cotes.btsOui!, match: match, marche: 'BTS', choix: 'BTS Oui')),
      const SizedBox(width: 8),
      Expanded(child: OddsButton(label: 'Non', cote: match.cotes.btsNon!, match: match, marche: 'BTS', choix: 'BTS Non')),
    ]);
  }
}
