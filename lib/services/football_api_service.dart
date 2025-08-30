import 'package:dio/dio.dart';
import '../models/match.dart';
import 'dio_client.dart';

class FootballApiService {
  final DioClient dioClient;
  FootballApiService(this.dioClient);

  Future<List<Match>> getLiveFixtures() async {
    return _getFixtures({'live': 'all'});
  }

  Future<List<Match>> getUpcomingFixtures({int nextHours = 48}) async {
    final now = DateTime.now();
    final to = now.add(Duration(hours: nextHours));
    return _getFixtures({
      'from': now.toIso8601String().split('T')[0],
      'to': to.toIso8601String().split('T')[0],
      'status': 'NS',
    });
  }

  Future<List<Match>> getFixturesByLeague(
      int leagueId, {
        DateTime? from,
        DateTime? to,
      }) async {
    final query = {'league': leagueId.toString()};
    if (from != null) query['from'] = from.toIso8601String().split('T')[0];
    if (to != null) query['to'] = to.toIso8601String().split('T')[0];
    return _getFixtures(query);
  }

  Future<List<Match>> getAllFixtures({int leagueId = 0, int season = 2025}) async {
    final query = {
      if (leagueId != 0) 'league': leagueId.toString(),
      'season': season.toString(),
    };
    return _getFixtures(query);
  }

  Future<List<Match>> _getFixtures(Map<String, dynamic> queryParameters) async {
    try {
      final Response res =
      await dioClient.dio.get('/fixtures', queryParameters: queryParameters);
      final data = res.data;
      final List list = (data['response'] as List?) ?? [];
      return list.map((e) => Match.fromApi(e as Map<String, dynamic>)).toList();
    } on DioException catch (e) {
      throw Exception('حدث خطأ في جلب البيانات: ${e.message}');
    }
  }
}
