import '../../models/league_model.dart';
import '../../models/sport_model.dart';

final List<LeagueModel> mockLeagues = [
  // Football
  LeagueModel(
    id: 'ligue1',
    nom: 'Ligue 1',
    pays: 'France',
    drapeau: '🇫🇷',
    sportType: SportType.football,
  ),
  LeagueModel(
    id: 'premier_league',
    nom: 'Premier League',
    pays: 'Angleterre',
    drapeau: '🏴󠁧󠁢󠁥󠁮󠁧󠁿',
    sportType: SportType.football,
  ),
  LeagueModel(
    id: 'la_liga',
    nom: 'La Liga',
    pays: 'Espagne',
    drapeau: '🇪🇸',
    sportType: SportType.football,
  ),
  LeagueModel(
    id: 'serie_a',
    nom: 'Serie A',
    pays: 'Italie',
    drapeau: '🇮🇹',
    sportType: SportType.football,
  ),
  LeagueModel(
    id: 'bundesliga',
    nom: 'Bundesliga',
    pays: 'Allemagne',
    drapeau: '🇩🇪',
    sportType: SportType.football,
  ),
  LeagueModel(
    id: 'champions_league',
    nom: 'Champions League',
    pays: 'Europe',
    drapeau: '🏆',
    sportType: SportType.football,
  ),
  // Basketball
  LeagueModel(
    id: 'nba',
    nom: 'NBA',
    pays: 'USA',
    drapeau: '🇺🇸',
    sportType: SportType.basketball,
  ),
  LeagueModel(
    id: 'euroleague',
    nom: 'EuroLeague',
    pays: 'Europe',
    drapeau: '🇪🇺',
    sportType: SportType.basketball,
  ),
  // Tennis
  LeagueModel(
    id: 'atp',
    nom: 'ATP Tour',
    pays: 'International',
    drapeau: '🎾',
    sportType: SportType.tennis,
  ),
  LeagueModel(
    id: 'roland_garros',
    nom: 'Roland-Garros',
    pays: 'France',
    drapeau: '🇫🇷',
    sportType: SportType.tennis,
  ),
  // MMA
  LeagueModel(
    id: 'ufc',
    nom: 'UFC',
    pays: 'USA',
    drapeau: '🇺🇸',
    sportType: SportType.mma,
  ),
];
