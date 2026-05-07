import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import '../models/match_model.dart';
import '../models/odds_model.dart';
import '../models/sport_model.dart';
import '../data/mock/mock_matches.dart';

class MatchProvider with ChangeNotifier {
  List<MatchModel> _matches = [];
  SportType? _selectedSport;
  Timer? _liveTimer;
  final _random = Random();

  List<MatchModel> get matches => _matches;
  SportType? get selectedSport => _selectedSport;

  List<MatchModel> get matchesEnDirect =>
      _matches.where((m) => m.estEnDirect).toList();

  List<MatchModel> get matchesAVenir =>
      _matches.where((m) => m.status == MatchStatus.aVenir).toList();

  List<MatchModel> get matchesTermines =>
      _matches.where((m) => m.status == MatchStatus.termine).toList();

  List<MatchModel> get filteredMatches {
    if (_selectedSport == null) return _matches;
    return _matches.where((m) => m.sportType == _selectedSport).toList();
  }

  List<MatchModel> get filteredMatchesEnDirect {
    if (_selectedSport == null) return matchesEnDirect;
    return matchesEnDirect
        .where((m) => m.sportType == _selectedSport)
        .toList();
  }

  List<MatchModel> get filteredMatchesAVenir {
    if (_selectedSport == null) return matchesAVenir;
    return matchesAVenir
        .where((m) => m.sportType == _selectedSport)
        .toList();
  }

  void loadMatches() {
    _matches = List.from(mockMatches);
    notifyListeners();
    _startLiveSimulation();
  }

  void selectSport(SportType? sport) {
    _selectedSport = sport;
    notifyListeners();
  }

  MatchModel? getMatchById(String id) {
    try {
      return _matches.firstWhere((m) => m.id == id);
    } catch (_) {
      return null;
    }
  }

  // Simulation de matchs en direct
  void _startLiveSimulation() {
    _liveTimer?.cancel();
    _liveTimer = Timer.periodic(const Duration(seconds: 10), (_) {
      _updateLiveMatches();
    });
  }

  void _updateLiveMatches() {
    bool updated = false;
    for (int i = 0; i < _matches.length; i++) {
      if (_matches[i].estEnDirect) {
        int newMinute = _matches[i].minute + 1;
        int newScoreDom = _matches[i].scoreDomicile;
        int newScoreExt = _matches[i].scoreExterieur;
        MatchStatus newStatus = _matches[i].status;

        // Possibilité de but (5% de chance par tick)
        if (_random.nextDouble() < 0.05) {
          if (_random.nextBool()) {
            newScoreDom++;
          } else {
            newScoreExt++;
          }
        }

        // Mi-temps
        if (newMinute == 45) {
          newStatus = MatchStatus.miTemps;
        } else if (newMinute > 45 && newMinute < 50) {
          // Pause mi-temps
        } else if (newMinute >= 50) {
          newStatus = MatchStatus.enDirect;
        }

        // Fin du match
        if (newMinute >= 90) {
          newStatus = MatchStatus.termine;
          newMinute = 90;
        }

        // Variation des cotes
        OddsModel newCotes = _matches[i].cotes;
        if (_random.nextDouble() < 0.3) {
          double variation = (_random.nextDouble() - 0.5) * 0.2;
          newCotes = _matches[i].cotes.copyWith(
            domicile: double.parse(
              (_matches[i].cotes.domicile + variation).clamp(1.01, 50.0).toStringAsFixed(2),
            ),
            exterieur: double.parse(
              (_matches[i].cotes.exterieur - variation).clamp(1.01, 50.0).toStringAsFixed(2),
            ),
          );
        }

        _matches[i] = _matches[i].copyWith(
          scoreDomicile: newScoreDom,
          scoreExterieur: newScoreExt,
          minute: newMinute,
          status: newStatus,
          cotes: newCotes,
        );
        updated = true;
      }
    }
    if (updated) notifyListeners();
  }

  @override
  void dispose() {
    _liveTimer?.cancel();
    super.dispose();
  }
}
