import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:animate_do/animate_do.dart';
import '../../config/theme/app_colors.dart';
import '../../config/theme/app_text_styles.dart';
import '../../models/sport_model.dart';
import '../../providers/auth_provider.dart';
import '../../providers/match_provider.dart';
import '../../providers/wallet_provider.dart';
import '../../widgets/match/match_card.dart';
import '../../widgets/match/live_indicator.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<MatchProvider>().loadMatches();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(gradient: AppColors.backgroundGradient),
        child: SafeArea(
          child: CustomScrollView(
            slivers: [
              // Header
              SliverToBoxAdapter(child: _buildHeader()),
              // Promo Banner
              SliverToBoxAdapter(child: _buildPromoBanner()),
              // Sport Tabs
              SliverToBoxAdapter(child: _buildSportTabs()),
              // Live Section
              SliverToBoxAdapter(child: _buildLiveSection()),
              // Upcoming Matches
              SliverToBoxAdapter(child: _buildUpcomingSection()),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Consumer2<AuthProvider, WalletProvider>(
      builder: (context, auth, wallet, _) {
        return Padding(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
          child: Row(children: [
            // Avatar + Greeting
            Container(
              width: 44, height: 44,
              decoration: BoxDecoration(
                gradient: AppColors.primaryGradient,
                borderRadius: BorderRadius.circular(14),
              ),
              child: const Center(child: Text('⚽', style: TextStyle(fontSize: 22))),
            ),
            const SizedBox(width: 12),
            Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('Bonjour 👋', style: AppTextStyles.bodySmall),
              Text(auth.currentUser?.prenom ?? 'Joueur', style: AppTextStyles.h4),
            ])),
            // Wallet
            GestureDetector(
              onTap: () => context.push('/wallet'),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                decoration: BoxDecoration(
                  color: AppColors.surfaceLight,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: AppColors.cardBorder),
                ),
                child: Row(children: [
                  const Icon(Icons.account_balance_wallet, color: AppColors.accent, size: 18),
                  const SizedBox(width: 8),
                  Text('${wallet.solde.toStringAsFixed(0)} F', style: GoogleFonts.poppins(color: AppColors.accent, fontSize: 14, fontWeight: FontWeight.w600)),
                ]),
              ),
            ),
          ]),
        );
      },
    );
  }

  Widget _buildPromoBanner() {
    return FadeInRight(
      child: Container(
        margin: const EdgeInsets.fromLTRB(20, 20, 20, 0),
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [Color(0xFF1B5E20), Color(0xFF00C853)],
            begin: Alignment.topLeft, end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(20),
          boxShadow: [BoxShadow(color: AppColors.primary.withValues(alpha: 0.3), blurRadius: 20, offset: const Offset(0, 8))],
        ),
        child: Row(children: [
          Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.2), borderRadius: BorderRadius.circular(8)),
              child: Text('🔥 BONUS', style: GoogleFonts.poppins(color: Colors.white, fontSize: 11, fontWeight: FontWeight.w600)),
            ),
            const SizedBox(height: 12),
            Text('10 000 FCFA\nde bienvenue !', style: GoogleFonts.poppins(color: Colors.white, fontSize: 22, fontWeight: FontWeight.w700, height: 1.2)),
            const SizedBox(height: 8),
            Text('Inscrivez-vous et recevez un bonus', style: GoogleFonts.inter(color: Colors.white70, fontSize: 12)),
          ])),
          const Text('🎁', style: TextStyle(fontSize: 60)),
        ]),
      ),
    );
  }

  Widget _buildSportTabs() {
    final sports = [null, ...SportType.values];
    return Consumer<MatchProvider>(
      builder: (context, matchProvider, _) {
        return Container(
          height: 50, margin: const EdgeInsets.only(top: 20),
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: sports.length,
            itemBuilder: (context, index) {
              final sport = sports[index];
              final isSelected = matchProvider.selectedSport == sport;
              return GestureDetector(
                onTap: () => matchProvider.selectSport(sport),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  decoration: BoxDecoration(
                    color: isSelected ? AppColors.primary : AppColors.surfaceLight,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: isSelected ? AppColors.primary : AppColors.cardBorder, width: 0.5),
                  ),
                  child: Center(
                    child: Text(
                      sport == null ? '🏟️ Tous' : '${sport.icone} ${sport.nom}',
                      style: GoogleFonts.inter(
                        color: isSelected ? Colors.white : AppColors.textSecondary,
                        fontSize: 13, fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        );
      },
    );
  }

  Widget _buildLiveSection() {
    return Consumer<MatchProvider>(
      builder: (context, matchProvider, _) {
        final liveMatches = matchProvider.filteredMatchesEnDirect;
        if (liveMatches.isEmpty) return const SizedBox.shrink();
        return Padding(
          padding: const EdgeInsets.fromLTRB(20, 24, 20, 0),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Row(children: [
              const LiveIndicator(), const SizedBox(width: 10),
              Text('En Direct', style: AppTextStyles.h3),
              const Spacer(),
              TextButton(onPressed: () => context.go('/live'), child: Text('Voir tout', style: GoogleFonts.inter(color: AppColors.primary, fontSize: 13, fontWeight: FontWeight.w500))),
            ]),
            const SizedBox(height: 12),
            ...liveMatches.take(3).map((m) => MatchCard(match: m)),
          ]),
        );
      },
    );
  }

  Widget _buildUpcomingSection() {
    return Consumer<MatchProvider>(
      builder: (context, matchProvider, _) {
        final upcoming = matchProvider.filteredMatchesAVenir;
        return Padding(
          padding: const EdgeInsets.fromLTRB(20, 24, 20, 20),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Row(children: [
              const Icon(Icons.schedule, color: AppColors.textSecondary, size: 20),
              const SizedBox(width: 8),
              Text('À venir', style: AppTextStyles.h3),
            ]),
            const SizedBox(height: 12),
            if (upcoming.isEmpty)
              Center(child: Padding(padding: const EdgeInsets.all(32), child: Text('Aucun match à venir pour ce sport', style: AppTextStyles.bodySmall)))
            else
              ...upcoming.map((m) => MatchCard(match: m)),
          ]),
        );
      },
    );
  }
}
