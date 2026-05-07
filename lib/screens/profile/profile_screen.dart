import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../../config/theme/app_colors.dart';
import '../../config/theme/app_text_styles.dart';
import '../../providers/auth_provider.dart';
import '../../providers/bet_slip_provider.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(gradient: AppColors.backgroundGradient),
        child: SafeArea(
          child: Consumer2<AuthProvider, BetSlipProvider>(
            builder: (context, auth, betSlip, _) {
              final user = auth.currentUser;
              return SingleChildScrollView(
                padding: const EdgeInsets.all(20),
                child: Column(children: [
                  // Header
                  Row(children: [
                    const Icon(Icons.person, color: AppColors.textSecondary, size: 28),
                    const SizedBox(width: 12),
                    Text('Mon Profil', style: AppTextStyles.h2),
                  ]),
                  const SizedBox(height: 24),
                  // Avatar + Info
                  Container(
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(gradient: AppColors.cardGradient, borderRadius: BorderRadius.circular(20), border: Border.all(color: AppColors.cardBorder)),
                    child: Column(children: [
                      Container(
                        width: 80, height: 80,
                        decoration: BoxDecoration(gradient: AppColors.primaryGradient, shape: BoxShape.circle),
                        child: Center(child: Text(user != null ? user.prenom[0].toUpperCase() : 'U', style: GoogleFonts.poppins(color: Colors.white, fontSize: 32, fontWeight: FontWeight.w700))),
                      ),
                      const SizedBox(height: 12),
                      Text(user?.nomComplet ?? 'Utilisateur', style: AppTextStyles.h3),
                      Text(user?.email ?? '', style: AppTextStyles.bodySmall),
                      Text(user?.telephone ?? '', style: AppTextStyles.bodySmall),
                    ]),
                  ),
                  const SizedBox(height: 20),
                  // Stats
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(color: AppColors.cardDark, borderRadius: BorderRadius.circular(16), border: Border.all(color: AppColors.cardBorder, width: 0.5)),
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Text('Statistiques', style: AppTextStyles.bodyMedium.copyWith(color: AppColors.textSecondary)),
                      const SizedBox(height: 16),
                      Row(children: [
                        _statItem('Total Paris', '${(user?.totalParis ?? 0) + betSlip.historique.length}', AppColors.info),
                        _statItem('Gagnés', '${user?.parisGagnes ?? 0}', AppColors.success),
                        _statItem('Perdus', '${user?.parisPerds ?? 0}', AppColors.error),
                      ]),
                      const SizedBox(height: 16),
                      // Taux de réussite
                      Row(children: [
                        Text('Taux de réussite', style: AppTextStyles.bodySmall),
                        const Spacer(),
                        Text('${user?.tauxReussite.toStringAsFixed(1) ?? '0'}%', style: AppTextStyles.bodyMedium.copyWith(color: AppColors.primary)),
                      ]),
                      const SizedBox(height: 8),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(4),
                        child: LinearProgressIndicator(
                          value: (user?.tauxReussite ?? 0) / 100,
                          backgroundColor: AppColors.surfaceLight,
                          valueColor: const AlwaysStoppedAnimation<Color>(AppColors.primary),
                          minHeight: 6,
                        ),
                      ),
                    ]),
                  ),
                  const SizedBox(height: 20),
                  // Menu items
                  _menuItem(Icons.account_balance_wallet, 'Portefeuille', () => context.push('/wallet')),
                  _menuItem(Icons.notifications_outlined, 'Notifications', () {}),
                  _menuItem(Icons.help_outline, 'Aide & Support', () {}),
                  _menuItem(Icons.info_outline, 'À propos', () {}),
                  const SizedBox(height: 20),
                  // Logout
                  GestureDetector(
                    onTap: () {
                      auth.logout();
                      context.go('/login');
                    },
                    child: Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: AppColors.error.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(color: AppColors.error.withValues(alpha: 0.3)),
                      ),
                      child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                        const Icon(Icons.logout, color: AppColors.error, size: 20),
                        const SizedBox(width: 10),
                        Text('Déconnexion', style: GoogleFonts.inter(color: AppColors.error, fontSize: 15, fontWeight: FontWeight.w600)),
                      ]),
                    ),
                  ),
                  const SizedBox(height: 20),
                  Text('BetSport v1.0.0', style: AppTextStyles.labelSmall),
                ]),
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _statItem(String label, String value, Color color) {
    return Expanded(child: Column(children: [
      Text(value, style: GoogleFonts.poppins(color: color, fontSize: 24, fontWeight: FontWeight.w700)),
      Text(label, style: AppTextStyles.labelSmall),
    ]));
  }

  Widget _menuItem(IconData icon, String title, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 8),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(color: AppColors.cardDark, borderRadius: BorderRadius.circular(14)),
        child: Row(children: [
          Icon(icon, color: AppColors.textSecondary, size: 22),
          const SizedBox(width: 14),
          Expanded(child: Text(title, style: AppTextStyles.bodyMedium)),
          const Icon(Icons.chevron_right, color: AppColors.textMuted, size: 20),
        ]),
      ),
    );
  }
}
