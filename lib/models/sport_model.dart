enum SportType {
  football,
  basketball,
  tennis,
  mma,
  volleyball,
  handball,
}

extension SportTypeExtension on SportType {
  String get nom {
    switch (this) {
      case SportType.football:
        return 'Football';
      case SportType.basketball:
        return 'Basketball';
      case SportType.tennis:
        return 'Tennis';
      case SportType.mma:
        return 'MMA';
      case SportType.volleyball:
        return 'Volleyball';
      case SportType.handball:
        return 'Handball';
    }
  }

  String get icone {
    switch (this) {
      case SportType.football:
        return '⚽';
      case SportType.basketball:
        return '🏀';
      case SportType.tennis:
        return '🎾';
      case SportType.mma:
        return '🥊';
      case SportType.volleyball:
        return '🏐';
      case SportType.handball:
        return '🤾';
    }
  }
}

class SportModel {
  final String id;
  final SportType type;
  final int matchsDisponibles;

  SportModel({
    required this.id,
    required this.type,
    this.matchsDisponibles = 0,
  });
}
