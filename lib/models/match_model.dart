import 'league_model.dart';
import 'odds_model.dart';
import 'sport_model.dart';

enum MatchStatus {
  aVenir,
  enDirect,
  miTemps,
  termine,
}

extension MatchStatusExtension on MatchStatus {
  String get label {
    switch (this) {
      case MatchStatus.aVenir:
        return 'À venir';
      case MatchStatus.enDirect:
        return 'EN DIRECT';
      case MatchStatus.miTemps:
        return 'Mi-temps';
      case MatchStatus.termine:
        return 'Terminé';
    }
  }
}

class MatchModel {
  final String id;
  final String equipeDomicile;
  final String equipeExterieur;
  final String logoDomicile;
  final String logoExterieur;
  final int scoreDomicile;
  final int scoreExterieur;
  final DateTime dateMatch;
  final MatchStatus status;
  final int minute;
  final LeagueModel ligue;
  final SportType sportType;
  final OddsModel cotes;
  final bool estFavori;

  MatchModel({
    required this.id,
    required this.equipeDomicile,
    required this.equipeExterieur,
    this.logoDomicile = '',
    this.logoExterieur = '',
    this.scoreDomicile = 0,
    this.scoreExterieur = 0,
    required this.dateMatch,
    this.status = MatchStatus.aVenir,
    this.minute = 0,
    required this.ligue,
    required this.sportType,
    required this.cotes,
    this.estFavori = false,
  });

  String get score => '$scoreDomicile - $scoreExterieur';
  bool get estEnDirect =>
      status == MatchStatus.enDirect || status == MatchStatus.miTemps;

  MatchModel copyWith({
    int? scoreDomicile,
    int? scoreExterieur,
    MatchStatus? status,
    int? minute,
    OddsModel? cotes,
    bool? estFavori,
  }) {
    return MatchModel(
      id: id,
      equipeDomicile: equipeDomicile,
      equipeExterieur: equipeExterieur,
      logoDomicile: logoDomicile,
      logoExterieur: logoExterieur,
      scoreDomicile: scoreDomicile ?? this.scoreDomicile,
      scoreExterieur: scoreExterieur ?? this.scoreExterieur,
      dateMatch: dateMatch,
      status: status ?? this.status,
      minute: minute ?? this.minute,
      ligue: ligue,
      sportType: sportType,
      cotes: cotes ?? this.cotes,
      estFavori: estFavori ?? this.estFavori,
    );
  }
}
