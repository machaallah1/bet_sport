import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../../config/theme/app_colors.dart';
import '../../config/theme/app_text_styles.dart';
import '../../providers/bet_slip_provider.dart';
import '../../providers/wallet_provider.dart';
import '../../widgets/common/gradient_button.dart';

class BetSlipScreen extends StatelessWidget {
  const BetSlipScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(gradient: AppColors.backgroundGradient),
        child: SafeArea(
          child: Consumer<BetSlipProvider>(
            builder: (context, betSlip, _) {
              return Column(children: [
                // Header
                Padding(
                  padding: const EdgeInsets.all(20),
                  child: Row(children: [
                    const Icon(Icons.receipt_long, color: AppColors.accent, size: 28),
                    const SizedBox(width: 12),
                    Text('Coupon', style: AppTextStyles.h2),
                    const Spacer(),
                    if (!betSlip.estVide)
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(color: AppColors.primary.withValues(alpha: 0.15), borderRadius: BorderRadius.circular(8)),
                        child: Text(betSlip.typePari.label, style: GoogleFonts.poppins(color: AppColors.primary, fontSize: 12, fontWeight: FontWeight.w600)),
                      ),
                  ]),
                ),

                if (betSlip.estVide)
                  Expanded(child: Center(child: Column(mainAxisSize: MainAxisSize.min, children: [
                    const Text('🎫', style: TextStyle(fontSize: 64)),
                    const SizedBox(height: 16),
                    Text('Coupon vide', style: AppTextStyles.h3),
                    const SizedBox(height: 8),
                    Text('Sélectionnez des cotes pour parier', style: AppTextStyles.bodySmall),
                  ])))
                else ...[
                  // Selections
                  Expanded(
                    child: ListView.builder(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      itemCount: betSlip.selections.length,
                      itemBuilder: (ctx, i) {
                        final sel = betSlip.selections[i];
                        return Container(
                          margin: const EdgeInsets.only(bottom: 10),
                          padding: const EdgeInsets.all(14),
                          decoration: BoxDecoration(color: AppColors.cardDark, borderRadius: BorderRadius.circular(14), border: Border.all(color: AppColors.cardBorder, width: 0.5)),
                          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                            Row(children: [
                              Expanded(child: Text('${sel.match.equipeDomicile} vs ${sel.match.equipeExterieur}', style: AppTextStyles.bodyMedium, maxLines: 1, overflow: TextOverflow.ellipsis)),
                              GestureDetector(
                                onTap: () => betSlip.retirerSelection(sel.match.id),
                                child: const Icon(Icons.close, color: AppColors.textMuted, size: 18),
                              ),
                            ]),
                            const SizedBox(height: 6),
                            Row(children: [
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                                decoration: BoxDecoration(color: AppColors.surfaceLight, borderRadius: BorderRadius.circular(6)),
                                child: Text(sel.marche, style: AppTextStyles.labelSmall),
                              ),
                              const SizedBox(width: 8),
                              Text(sel.choix, style: AppTextStyles.bodySmall.copyWith(color: AppColors.primary)),
                              const Spacer(),
                              Text(sel.cote.toStringAsFixed(2), style: AppTextStyles.odds),
                            ]),
                          ]),
                        );
                      },
                    ),
                  ),

                  // Bottom: Mise + Gains
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(color: AppColors.surface, border: Border(top: BorderSide(color: AppColors.cardBorder))),
                    child: Column(children: [
                      // Mise
                      Row(children: [
                        Text('Mise', style: AppTextStyles.bodyMedium),
                        const Spacer(),
                        Container(
                          width: 140,
                          padding: const EdgeInsets.symmetric(horizontal: 12),
                          decoration: BoxDecoration(color: AppColors.surfaceLight, borderRadius: BorderRadius.circular(10), border: Border.all(color: AppColors.cardBorder)),
                          child: Row(children: [
                            Expanded(child: TextField(
                              keyboardType: TextInputType.number,
                              style: GoogleFonts.poppins(color: AppColors.accent, fontSize: 16, fontWeight: FontWeight.w600),
                              decoration: const InputDecoration(border: InputBorder.none, hintText: '100'),
                              controller: TextEditingController(text: betSlip.mise.toStringAsFixed(0)),
                              onChanged: (v) {
                                final val = double.tryParse(v);
                                if (val != null) betSlip.setMise(val);
                              },
                            )),
                            Text('F', style: GoogleFonts.poppins(color: AppColors.textMuted, fontSize: 14)),
                          ]),
                        ),
                      ]),
                      const SizedBox(height: 12),
                      // Cote totale
                      Row(children: [
                        Text('Cote totale', style: AppTextStyles.bodySmall),
                        const Spacer(),
                        Text(betSlip.coteTotal.toStringAsFixed(2), style: AppTextStyles.odds),
                      ]),
                      const SizedBox(height: 8),
                      // Gain potentiel
                      Row(children: [
                        Text('Gain potentiel', style: AppTextStyles.bodyMedium.copyWith(color: AppColors.primary)),
                        const Spacer(),
                        Text('${betSlip.gainPotentiel.toStringAsFixed(0)} F', style: AppTextStyles.amountSmall),
                      ]),
                      const SizedBox(height: 16),
                      GradientButton(
                        text: 'Valider le pari',
                        icon: Icons.check_circle,
                        onPressed: () {
                          final wallet = context.read<WalletProvider>();
                          if (wallet.placerPari(betSlip.mise, 'Pari ${betSlip.typePari.label}')) {
                            betSlip.placerPari();
                            ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                              content: const Text('✅ Pari validé avec succès !'),
                              backgroundColor: AppColors.primary,
                              behavior: SnackBarBehavior.floating,
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                            ));
                          } else {
                            ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                              content: const Text('❌ Solde insuffisant'),
                              backgroundColor: AppColors.error,
                              behavior: SnackBarBehavior.floating,
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                            ));
                          }
                        },
                      ),
                    ]),
                  ),
                ],
              ]);
            },
          ),
        ),
      ),
    );
  }
}
