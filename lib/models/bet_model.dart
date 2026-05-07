import 'match_model.dart';

enum BetStatus {
  enCours('En cours'),
  gagne('Gagné'),
  perdu('Perdu');

  final String label;
  const BetStatus(this.label);
}

enum BetType {
  simple('Simple'),
  combine('Combiné');

  final String label;
  const BetType(this.label);
}

class BetSelection {
  final MatchModel match;
  final String marche;  // ex: "1X2", "Over/Under", etc.
  final String choix;   // ex: "Domicile", "Nul", "Extérieur", "+2.5"
  final double cote;

  BetSelection({
    required this.match,
    required this.marche,
    required this.choix,
    required this.cote,
  });
}

class BetModel {
  final String id;
  final List<BetSelection> selections;
  final double mise;
  final double coteTotal;
  final double gainPotentiel;
  final BetType type;
  final BetStatus status;
  final DateTime datePari;

  BetModel({
    required this.id,
    required this.selections,
    required this.mise,
    required this.coteTotal,
    required this.gainPotentiel,
    required this.type,
    this.status = BetStatus.enCours,
    DateTime? datePari,
  }) : datePari = datePari ?? DateTime.now();

  BetModel copyWith({
    BetStatus? status,
  }) {
    return BetModel(
      id: id,
      selections: selections,
      mise: mise,
      coteTotal: coteTotal,
      gainPotentiel: gainPotentiel,
      type: type,
      status: status ?? this.status,
      datePari: datePari,
    );
  }
}
