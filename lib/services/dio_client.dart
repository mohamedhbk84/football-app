import 'package:dio/dio.dart';

class DioClient {
  late Dio dio;

  void configure() {
    dio = Dio(
      BaseOptions(
        baseUrl: 'https://v3.football.api-sports.io', // API-FOOTBALL base
        connectTimeout: const Duration(seconds: 15),
        receiveTimeout: const Duration(seconds: 20),
        headers: {
          'x-rapidapi-key': '915838b11dd492d336d356974e3306f5', // or 'x-apisports-key'
          'x-rapidapi-host': 'v3.football.api-sports.io',
        },
      ),
    );
    dio.interceptors.add(InterceptorsWrapper(
      onRequest: (options, handler) {
        return handler.next(options);
      },
      onError: (e, handler) {
        print('Dio error: ${e.message}');
        return handler.next(e);
      },
    ));
  }
}
