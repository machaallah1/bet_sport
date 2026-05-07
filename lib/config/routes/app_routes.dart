import 'package:go_router/go_router.dart';
import '../../screens/splash/splash_screen.dart';
import '../../screens/onboarding/onboarding_screen.dart';
import '../../screens/auth/login_screen.dart';
import '../../screens/auth/register_screen.dart';
import '../../screens/home/home_screen.dart';
import '../../screens/match_detail/match_detail_screen.dart';
import '../../screens/live/live_matches_screen.dart';
import '../../screens/bet_slip/bet_slip_screen.dart';
import '../../screens/my_bets/my_bets_screen.dart';
import '../../screens/wallet/wallet_screen.dart';
import '../../screens/profile/profile_screen.dart';
import '../../widgets/navigation/main_shell.dart';

class AppRoutes {
  static const String splash = '/';
  static const String onboarding = '/onboarding';
  static const String login = '/login';
  static const String register = '/register';
  static const String home = '/home';
  static const String matchDetail = '/match/:id';
  static const String live = '/live';
  static const String betSlip = '/bet-slip';
  static const String myBets = '/my-bets';
  static const String wallet = '/wallet';
  static const String profile = '/profile';

  static final GoRouter router = GoRouter(
    initialLocation: splash,
    routes: [
      GoRoute(
        path: splash,
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: onboarding,
        builder: (context, state) => const OnboardingScreen(),
      ),
      GoRoute(
        path: login,
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: register,
        builder: (context, state) => const RegisterScreen(),
      ),
      // Shell avec Bottom Navigation
      ShellRoute(
        builder: (context, state, child) => MainShell(child: child),
        routes: [
          GoRoute(
            path: home,
            pageBuilder: (context, state) => const NoTransitionPage(
              child: HomeScreen(),
            ),
          ),
          GoRoute(
            path: live,
            pageBuilder: (context, state) => const NoTransitionPage(
              child: LiveMatchesScreen(),
            ),
          ),
          GoRoute(
            path: betSlip,
            pageBuilder: (context, state) => const NoTransitionPage(
              child: BetSlipScreen(),
            ),
          ),
          GoRoute(
            path: myBets,
            pageBuilder: (context, state) => const NoTransitionPage(
              child: MyBetsScreen(),
            ),
          ),
          GoRoute(
            path: profile,
            pageBuilder: (context, state) => const NoTransitionPage(
              child: ProfileScreen(),
            ),
          ),
        ],
      ),
      GoRoute(
        path: matchDetail,
        builder: (context, state) {
          final matchId = state.pathParameters['id']!;
          return MatchDetailScreen(matchId: matchId);
        },
      ),
      GoRoute(
        path: wallet,
        builder: (context, state) => const WalletScreen(),
      ),
    ],
  );
}
