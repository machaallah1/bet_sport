import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../../config/theme/app_colors.dart';
import '../../config/theme/app_text_styles.dart';
import '../../models/bet_model.dart';
import '../../providers/bet_slip_provider.dart';

class MyBetsScreen extends StatefulWidget {
  const MyBetsScreen({super.key});
  @override
  State<MyBetsScreen> createState() => _MyBetsScreenState();
}

class _MyBetsScreenState extends State<MyBetsScreen> with SingleTickerProviderStateMixin {
  late TabController _tabCtrl;

  @override
  void initState() {
    super.initState();
    _tabCtrl = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() { _tabCtrl.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(gradient: AppColors.backgroundGradient),
        child: SafeArea(
          child: Column(children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
              child: Row(children: [
                const Icon(Icons.history, color: AppColors.textSecondary, size: 28),
                const SizedBox(width: 12),
                Text('Mes Paris', style: AppTextStyles.h2),
              ]),
            ),
            const SizedBox(height: 16),
            // Tabs
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 20),
              decoration: BoxDecoration(color: AppColors.surfaceLight, borderRadius: BorderRadius.circular(12)),
              child: TabBar(
                controller: _tabCtrl,
                indicator: BoxDecoration(color: AppColors.primary, borderRadius: BorderRadius.circular(12)),
                indicatorSize: TabBarIndicatorSize.tab,
                labelColor: Colors.white, unselectedLabelColor: AppColors.textMuted,
                labelStyle: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w600),
                dividerHeight: 0,
                tabs: const [Tab(text: 'En cours'), Tab(text: 'Gagnés'), Tab(text: 'Perdus')],
              ),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: Consumer<BetSlipProvider>(
                builder: (context, betSlip, _) {
                  return TabBarView(controller: _tabCtrl, children: [
                    _buildBetList(betSlip.parisEnCours, '🎫', 'Aucun pari en cours'),
                    _buildBetList(betSlip.parisGagnes, '🏆', 'Aucun pari gagné'),
                    _buildBetList(betSlip.parisPerds, '😔', 'Aucun pari perdu'),
                  ]);
                },
              ),
            ),
          ]),
        ),
      ),
    );
  }

  Widget _buildBetList(List<BetModel> bets, String emoji, String emptyText) {
    if (bets.isEmpty) {
      return Center(child: Column(mainAxisSize: MainAxisSize.min, children: [
        Text(emoji, style: const TextStyle(fontSize: 48)),
        const SizedBox(height: 12),
        Text(emptyText, style: AppTextStyles.bodySmall),
      ]));
    }
    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      itemCount: bets.length,
      itemBuilder: (ctx, i) => _buildBetCard(bets[i]),
    );
  }

  Widget _buildBetCard(BetModel bet) {
    Color statusColor;
    switch (bet.status) {
      case BetStatus.enCours: statusColor = AppColors.warning; break;
      case BetStatus.gagne: statusColor = AppColors.success; break;
      case BetStatus.perdu: statusColor = AppColors.error; break;
    }
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: AppColors.cardDark, borderRadius: BorderRadius.circular(16), border: Border.all(color: AppColors.cardBorder, width: 0.5)),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
            decoration: BoxDecoration(color: statusColor.withValues(alpha: 0.15), borderRadius: BorderRadius.circular(6)),
            child: Text(bet.status.label, style: GoogleFonts.inter(color: statusColor, fontSize: 11, fontWeight: FontWeight.w600)),
          ),
          const SizedBox(width: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
            decoration: BoxDecoration(color: AppColors.surfaceLight, borderRadius: BorderRadius.circular(6)),
            child: Text(bet.type.label, style: AppTextStyles.labelSmall),
          ),
          const Spacer(),
          Text('Cote: ${bet.coteTotal.toStringAsFixed(2)}', style: AppTextStyles.oddsSmall),
        ]),
        const SizedBox(height: 12),
        ...bet.selections.map((s) => Padding(
          padding: const EdgeInsets.only(bottom: 6),
          child: Row(children: [
            const Icon(Icons.sports_soccer, size: 14, color: AppColors.textMuted),
            const SizedBox(width: 8),
            Expanded(child: Text('${s.match.equipeDomicile} vs ${s.match.equipeExterieur}', style: AppTextStyles.bodySmall, maxLines: 1, overflow: TextOverflow.ellipsis)),
            Text(s.choix, style: AppTextStyles.bodySmall.copyWith(color: AppColors.primary)),
          ]),
        )),
        const Divider(color: AppColors.cardBorder, height: 20),
        Row(children: [
          Text('Mise: ${bet.mise.toStringAsFixed(0)} F', style: AppTextStyles.bodySmall),
          const Spacer(),
          Text('Gain: ${bet.gainPotentiel.toStringAsFixed(0)} F', style: AppTextStyles.bodyMedium.copyWith(color: AppColors.primary)),
        ]),
      ]),
    );
  }
}
