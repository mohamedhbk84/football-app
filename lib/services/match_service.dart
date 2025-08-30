import 'package:flutter/material.dart';
import '../models/match.dart';
import 'football_api_service.dart';

class MatchesProvider extends ChangeNotifier {
  final FootballApiService api;

  MatchesProvider(this.api);

  List<Match> _matches = [];
  List<Match> get matches => _matches;

  bool _loading = false;
  bool get loading => _loading;

  String? _error;
  String? get error => _error;

  Future<void> loadLiveMatches() async {
    _loading = true;
    _error = null;
    notifyListeners();

    try {
      _matches = await api.getLiveFixtures();
    } catch (e) {
      _error = e.toString();
    } finally {
      _loading = false;
      notifyListeners();
    }
  }

  Future<void> retry() async {
    await loadLiveMatches();
  }
}
