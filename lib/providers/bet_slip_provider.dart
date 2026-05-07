import 'package:flutter/material.dart';
import '../models/bet_model.dart';
import '../models/match_model.dart';

class BetSlipProvider with ChangeNotifier {
  final List<BetSelection> _selections = [];
  double _mise = 100.0;
  final List<BetModel> _historique = [];

  List<BetSelection> get selections => List.unmodifiable(_selections);
  double get mise => _mise;
  List<BetModel> get historique => List.unmodifiable(_historique);
  int get nombreSelections => _selections.length;
  bool get estVide => _selections.isEmpty;

  double get coteTotal {
    if (_selections.isEmpty) return 0;
    return _selections.fold(1.0, (total, s) => total * s.cote);
  }

  double get gainPotentiel => _mise * coteTotal;

  BetType get typePari =>
      _selections.length <= 1 ? BetType.simple : BetType.combine;

  bool isMatchSelected(String matchId) {
    return _selections.any((s) => s.match.id == matchId);
  }

  String? getSelectionChoix(String matchId) {
    try {
      return _selections.firstWhere((s) => s.match.id == matchId).choix;
    } catch (_) {
      return null;
    }
  }

  void ajouterSelection({
    required MatchModel match,
    required String marche,
    required String choix,
    required double cote,
  }) {
    // Retirer une éventuelle sélection existante pour ce match
    _selections.removeWhere((s) => s.match.id == match.id);

    _selections.add(BetSelection(
      match: match,
      marche: marche,
      choix: choix,
      cote: cote,
    ));
    notifyListeners();
  }

  void retirerSelection(String matchId) {
    _selections.removeWhere((s) => s.match.id == matchId);
    notifyListeners();
  }

  void setMise(double montant) {
    _mise = montant.clamp(100, 1000000);
    notifyListeners();
  }

  void viderCoupon() {
    _selections.clear();
    _mise = 100.0;
    notifyListeners();
  }

  /// Place le pari et retourne le BetModel créé, ou null si erreur
  BetModel? placerPari() {
    if (_selections.isEmpty) return null;

    final pari = BetModel(
      id: 'bet_${DateTime.now().millisecondsSinceEpoch}',
      selections: List.from(_selections),
      mise: _mise,
      coteTotal: double.parse(coteTotal.toStringAsFixed(2)),
      gainPotentiel: double.parse(gainPotentiel.toStringAsFixed(0)),
      type: typePari,
      status: BetStatus.enCours,
    );

    _historique.insert(0, pari);
    _selections.clear();
    _mise = 100.0;
    notifyListeners();
    return pari;
  }

  List<BetModel> get parisEnCours =>
      _historique.where((b) => b.status == BetStatus.enCours).toList();

  List<BetModel> get parisGagnes =>
      _historique.where((b) => b.status == BetStatus.gagne).toList();

  List<BetModel> get parisPerds =>
      _historique.where((b) => b.status == BetStatus.perdu).toList();

  // Simuler le résultat d'un pari (pour la démo)
  void simulerResultat(String betId, bool gagne) {
    final index = _historique.indexWhere((b) => b.id == betId);
    if (index != -1) {
      _historique[index] = _historique[index].copyWith(
        status: gagne ? BetStatus.gagne : BetStatus.perdu,
      );
      notifyListeners();
    }
  }
}
