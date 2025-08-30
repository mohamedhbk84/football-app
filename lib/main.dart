import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:football_voice_app/services/football_api_service.dart';
import 'package:football_voice_app/services/match_service.dart';
import 'package:provider/provider.dart';
import 'core/app_router.dart';
import 'core/app_theme.dart';
import 'services/dio_client.dart';
import 'services/auth_service.dart';
import 'services/room_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        Provider<DioClient>(create: (_) => DioClient()..configure()),
        ChangeNotifierProvider<AuthService>(create: (_) => AuthService()),
        ChangeNotifierProvider<RoomService>(create: (_) => RoomService()),
        ChangeNotifierProvider<MatchesProvider>(
          create: (context) => MatchesProvider(FootballApiService(context.read<DioClient>()))..loadLiveMatches(),
        ),
      ],
      child: MaterialApp.router(
        title: 'Football App',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light,
        routerConfig: appRouter,
      ),
    );
  }
}
