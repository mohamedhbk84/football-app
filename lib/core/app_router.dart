import 'package:flutter/material.dart';
import '../screens/splash/splash_screen.dart';
import '../screens/auth/login_screen.dart';
import '../screens/matches/matches_screen.dart';
import '../screens/rooms/rooms_screen.dart';

final appRouter = _router();

RouterConfig<Object> _router() {
  return RouterConfig(
    routerDelegate: AppRouterDelegate(),
    routeInformationParser: _AppRouteParser(),
    routeInformationProvider: PlatformRouteInformationProvider(
      initialRouteInformation: const RouteInformation(location: '/'),
    ),
  );
}

enum AppRoute { splash, login, matches, rooms }

class AppRouterDelegate extends RouterDelegate<Object>
    with ChangeNotifier, PopNavigatorRouterDelegateMixin<Object> {
  @override
  final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

  AppRoute _current = AppRoute.splash;

  AppRouterDelegate();

  @override
  Widget build(BuildContext context) {
    return Navigator(
      key: navigatorKey,
      pages: [
        const MaterialPage(child: SplashScreen()),
        if (_current == AppRoute.login)
          const MaterialPage(child: LoginScreen()),
        if (_current == AppRoute.matches)
          const MaterialPage(child: MatchesScreen()),
        if (_current == AppRoute.rooms)
          const MaterialPage(child: RoomsScreen()),
      ],
      onPopPage: (route, result) {
        if (!route.didPop(result)) {
          return false;
        }
        return true;
      },
    );
  }

  void go(AppRoute route) {
    _current = route;
    notifyListeners();
  }

  @override
  Future<void> setNewRoutePath(configuration) async {
  }

  static AppRouterDelegate of(BuildContext context) =>
      Router.of(context).routerDelegate as AppRouterDelegate;
}

class _AppRouteParser extends RouteInformationParser<Object> {
  @override
  Future<Object> parseRouteInformation(
      RouteInformation routeInformation) async {
    return {};
  }
}
