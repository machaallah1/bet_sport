import 'sport_model.dart';

class LeagueModel {
  final String id;
  final String nom;
  final String pays;
  final String drapeau;
  final SportType sportType;

  LeagueModel({
    required this.id,
    required this.nom,
    required this.pays,
    required this.drapeau,
    required this.sportType,
  });
}
