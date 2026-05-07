import 'package:flutter/material.dart';
import '../models/user_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthProvider with ChangeNotifier {
  UserModel? _currentUser;
  bool _isLoading = false;
  bool _isLoggedIn = false;
  bool _hasSeenOnboarding = false;

  UserModel? get currentUser => _currentUser;
  bool get isLoading => _isLoading;
  bool get isLoggedIn => _isLoggedIn;
  bool get hasSeenOnboarding => _hasSeenOnboarding;

  // Utilisateurs locaux simulés
  final List<UserModel> _users = [
    UserModel(
      id: 'user_demo',
      nom: 'Diallo',
      prenom: 'Mamadou',
      email: 'demo@betsport.com',
      telephone: '+237 690 000 000',
      solde: 25000.0,
      totalParis: 47,
      parisGagnes: 28,
      parisPerds: 19,
    ),
  ];

  // Map email → mot de passe
  final Map<String, String> _passwords = {
    'demo@betsport.com': 'demo123',
  };

  Future<void> checkLoginStatus() async {
    _isLoading = true;
    notifyListeners();

    final prefs = await SharedPreferences.getInstance();
    _hasSeenOnboarding = prefs.getBool('hasSeenOnboarding') ?? false;
    final savedEmail = prefs.getString('currentUserEmail');

    if (savedEmail != null) {
      _currentUser = _users.firstWhere(
        (u) => u.email == savedEmail,
        orElse: () => _users.first,
      );
      _isLoggedIn = true;
    }

    _isLoading = false;
    notifyListeners();
  }

  Future<void> setOnboardingSeen() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('hasSeenOnboarding', true);
    _hasSeenOnboarding = true;
    notifyListeners();
  }

  Future<String?> login(String email, String password) async {
    _isLoading = true;
    notifyListeners();

    // Simuler un délai réseau
    await Future.delayed(const Duration(seconds: 1));

    if (_passwords.containsKey(email) && _passwords[email] == password) {
      _currentUser = _users.firstWhere((u) => u.email == email);
      _isLoggedIn = true;

      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('currentUserEmail', email);

      _isLoading = false;
      notifyListeners();
      return null; // Pas d'erreur
    }

    _isLoading = false;
    notifyListeners();
    return 'Email ou mot de passe incorrect';
  }

  Future<String?> register({
    required String nom,
    required String prenom,
    required String email,
    required String telephone,
    required String password,
  }) async {
    _isLoading = true;
    notifyListeners();

    await Future.delayed(const Duration(seconds: 1));

    // Vérifier si l'email existe déjà
    if (_passwords.containsKey(email)) {
      _isLoading = false;
      notifyListeners();
      return 'Cet email est déjà utilisé';
    }

    // Créer un nouvel utilisateur
    final newUser = UserModel(
      id: 'user_${DateTime.now().millisecondsSinceEpoch}',
      nom: nom,
      prenom: prenom,
      email: email,
      telephone: telephone,
      solde: 10000.0, // Solde de bienvenue
    );

    _users.add(newUser);
    _passwords[email] = password;
    _currentUser = newUser;
    _isLoggedIn = true;

    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('currentUserEmail', email);

    _isLoading = false;
    notifyListeners();
    return null;
  }

  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('currentUserEmail');
    _currentUser = null;
    _isLoggedIn = false;
    notifyListeners();
  }

  void updateSolde(double montant) {
    if (_currentUser != null) {
      _currentUser = _currentUser!.copyWith(
        solde: _currentUser!.solde + montant,
      );
      notifyListeners();
    }
  }

  void updateStats({bool gagne = false}) {
    if (_currentUser != null) {
      _currentUser = _currentUser!.copyWith(
        totalParis: _currentUser!.totalParis + 1,
        parisGagnes: _currentUser!.parisGagnes + (gagne ? 1 : 0),
        parisPerds: _currentUser!.parisPerds + (gagne ? 0 : 1),
      );
      notifyListeners();
    }
  }
}
