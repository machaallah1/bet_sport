import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../config/theme/app_colors.dart';
import '../../config/theme/app_text_styles.dart';
import '../../providers/match_provider.dart';
import '../../widgets/match/match_card.dart';
import '../../widgets/match/live_indicator.dart';

class LiveMatchesScreen extends StatelessWidget {
  const LiveMatchesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(gradient: AppColors.backgroundGradient),
        child: SafeArea(
          child: Column(children: [
            Padding(
              padding: const EdgeInsets.all(20),
              child: Row(children: [
                const LiveIndicator(size: 10),
                const SizedBox(width: 12),
                Text('Matchs en Direct', style: AppTextStyles.h2),
              ]),
            ),
            Expanded(
              child: Consumer<MatchProvider>(
                builder: (context, matchProv, _) {
                  final live = matchProv.matchesEnDirect;
                  if (live.isEmpty) {
                    return Center(child: Column(mainAxisSize: MainAxisSize.min, children: [
                      const Text('📺', style: TextStyle(fontSize: 64)),
                      const SizedBox(height: 16),
                      Text('Aucun match en direct', style: AppTextStyles.body),
                      const SizedBox(height: 8),
                      Text('Revenez plus tard !', style: AppTextStyles.bodySmall),
                    ]));
                  }
                  return ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    itemCount: live.length,
                    itemBuilder: (ctx, i) => MatchCard(match: live[i]),
                  );
                },
              ),
            ),
          ]),
        ),
      ),
    );
  }
}
