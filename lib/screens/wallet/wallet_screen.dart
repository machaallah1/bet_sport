import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:fl_chart/fl_chart.dart';
import '../../config/theme/app_colors.dart';
import '../../config/theme/app_text_styles.dart';
import '../../providers/wallet_provider.dart';

class WalletScreen extends StatelessWidget {
  const WalletScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(gradient: AppColors.backgroundGradient),
        child: SafeArea(
          child: Consumer<WalletProvider>(
            builder: (context, wallet, _) {
              return SingleChildScrollView(
                child: Column(children: [
                  // Header
                  Padding(
                    padding: const EdgeInsets.all(20),
                    child: Row(children: [
                      IconButton(icon: const Icon(Icons.arrow_back_ios, color: Colors.white), onPressed: () => Navigator.pop(context)),
                      Text('Portefeuille', style: AppTextStyles.h2),
                    ]),
                  ),
                  // Solde Card
                  Container(
                    margin: const EdgeInsets.symmetric(horizontal: 20),
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      gradient: AppColors.primaryGradient,
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [BoxShadow(color: AppColors.primary.withValues(alpha: 0.3), blurRadius: 20, offset: const Offset(0, 8))],
                    ),
                    child: Column(children: [
                      Text('Solde disponible', style: GoogleFonts.inter(color: Colors.white70, fontSize: 14)),
                      const SizedBox(height: 8),
                      Text('${wallet.solde.toStringAsFixed(0)} FCFA', style: GoogleFonts.poppins(color: Colors.white, fontSize: 32, fontWeight: FontWeight.w700)),
                      const SizedBox(height: 20),
                      Row(children: [
                        Expanded(child: _actionBtn(context, '💰 Déposer', () => _showDepositDialog(context, wallet))),
                        const SizedBox(width: 12),
                        Expanded(child: _actionBtn(context, '🏧 Retirer', () => _showWithdrawDialog(context, wallet))),
                      ]),
                    ]),
                  ),
                  // Chart
                  Container(
                    margin: const EdgeInsets.all(20),
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(color: AppColors.cardDark, borderRadius: BorderRadius.circular(16), border: Border.all(color: AppColors.cardBorder, width: 0.5)),
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Text('Évolution du solde', style: AppTextStyles.bodyMedium),
                      const SizedBox(height: 20),
                      SizedBox(
                        height: 180,
                        child: LineChart(LineChartData(
                          gridData: const FlGridData(show: false),
                          titlesData: const FlTitlesData(show: false),
                          borderData: FlBorderData(show: false),
                          lineBarsData: [
                            LineChartBarData(
                              spots: wallet.historiquesolde.asMap().entries.map((e) => FlSpot(e.key.toDouble(), e.value)).toList(),
                              isCurved: true,
                              color: AppColors.primary,
                              barWidth: 3,
                              isStrokeCapRound: true,
                              dotData: const FlDotData(show: false),
                              belowBarData: BarAreaData(show: true, color: AppColors.primary.withValues(alpha: 0.1)),
                            ),
                          ],
                        )),
                      ),
                    ]),
                  ),
                  // Transactions
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Text('Historique', style: AppTextStyles.h3),
                      const SizedBox(height: 12),
                      ...wallet.transactions.map((tx) => Container(
                        margin: const EdgeInsets.only(bottom: 8),
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(color: AppColors.cardDark, borderRadius: BorderRadius.circular(12)),
                        child: Row(children: [
                          Text(tx.type.icone, style: const TextStyle(fontSize: 24)),
                          const SizedBox(width: 12),
                          Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                            Text(tx.description, style: AppTextStyles.bodyMedium),
                            Text(tx.type.label, style: AppTextStyles.labelSmall),
                          ])),
                          Text(
                            '${tx.montant > 0 ? '+' : ''}${tx.montant.toStringAsFixed(0)} F',
                            style: GoogleFonts.poppins(
                              color: tx.montant > 0 ? AppColors.success : AppColors.error,
                              fontSize: 14, fontWeight: FontWeight.w600,
                            ),
                          ),
                        ]),
                      )),
                    ]),
                  ),
                  const SizedBox(height: 32),
                ]),
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _actionBtn(BuildContext context, String text, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.2), borderRadius: BorderRadius.circular(12)),
        child: Center(child: Text(text, style: GoogleFonts.inter(color: Colors.white, fontSize: 14, fontWeight: FontWeight.w600))),
      ),
    );
  }

  void _showDepositDialog(BuildContext context, WalletProvider wallet) {
    final ctrl = TextEditingController();
    showDialog(context: context, builder: (ctx) => AlertDialog(
      backgroundColor: AppColors.surface,
      title: Text('Dépôt', style: AppTextStyles.h3),
      content: TextField(controller: ctrl, keyboardType: TextInputType.number, style: GoogleFonts.poppins(color: Colors.white, fontSize: 18), decoration: const InputDecoration(hintText: 'Montant en FCFA')),
      actions: [
        TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Annuler')),
        ElevatedButton(onPressed: () {
          final val = double.tryParse(ctrl.text);
          if (val != null && val > 0) { wallet.deposer(val); Navigator.pop(ctx); }
        }, child: const Text('Déposer')),
      ],
    ));
  }

  void _showWithdrawDialog(BuildContext context, WalletProvider wallet) {
    final ctrl = TextEditingController();
    showDialog(context: context, builder: (ctx) => AlertDialog(
      backgroundColor: AppColors.surface,
      title: Text('Retrait', style: AppTextStyles.h3),
      content: TextField(controller: ctrl, keyboardType: TextInputType.number, style: GoogleFonts.poppins(color: Colors.white, fontSize: 18), decoration: const InputDecoration(hintText: 'Montant en FCFA')),
      actions: [
        TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Annuler')),
        ElevatedButton(onPressed: () {
          final val = double.tryParse(ctrl.text);
          if (val != null && val > 0) { wallet.retirer(val); Navigator.pop(ctx); }
        }, child: const Text('Retirer')),
      ],
    ));
  }
}
