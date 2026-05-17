import 'dart:async';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:page_transition/page_transition.dart';
import 'package:provider/provider.dart';
import '/main.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'serialization_util.dart';
import '/index.dart';
export 'package:go_router/go_router.dart';
export 'serialization_util.dart';

const kTransitionInfoKey = '__transition_info__';
GlobalKey<NavigatorState> appNavigatorKey = GlobalKey<NavigatorState>();

class AppStateNotifier extends ChangeNotifier {
  AppStateNotifier._();
  static AppStateNotifier? _instance;
  static AppStateNotifier get instance => _instance ??= AppStateNotifier._();
  bool showSplashImage = true;
  void stopShowingSplashImage() { showSplashImage = false; notifyListeners(); }
}

GoRouter createRouter(AppStateNotifier appStateNotifier) => GoRouter(
  initialLocation: '/',
  debugLogDiagnostics: true,
  refreshListenable: appStateNotifier,
  navigatorKey: appNavigatorKey,
  errorBuilder: (context, state) => const LoginPageWidget(),
  routes: [
    FFRoute(name: '_initialize', path: '/', builder: (context, _) => const LoginPageWidget()),
    FFRoute(name: LoginPageWidget.routeName,         path: LoginPageWidget.routePath,         builder: (context, params) => const LoginPageWidget()),
    FFRoute(name: HomePageWidget.routeName,          path: HomePageWidget.routePath,          builder: (context, params) => const HomePageWidget()),
    FFRoute(name: MisMascotasPageWidget.routeName,   path: MisMascotasPageWidget.routePath,   builder: (context, params) => const MisMascotasPageWidget()),
    FFRoute(name: EventosPageWidget.routeName,       path: EventosPageWidget.routePath,       builder: (context, params) => const EventosPageWidget()),
    FFRoute(name: PerfilPageWidget.routeName,        path: PerfilPageWidget.routePath,        builder: (context, params) => const PerfilPageWidget()),
    FFRoute(name: DetalleMascotaPageWidget.routeName,path: DetalleMascotaPageWidget.routePath,builder: (context, params) => const DetalleMascotaPageWidget()),
    FFRoute(name: CrearEventoPageWidget.routeName,   path: CrearEventoPageWidget.routePath,   builder: (context, params) => const CrearEventoPageWidget()),
    FFRoute(name: EditarPerfilPageWidget.routeName,  path: EditarPerfilPageWidget.routePath,  builder: (context, params) => const EditarPerfilPageWidget()),
    FFRoute(name: PasaporteSaludPageWidget.routeName,path: PasaporteSaludPageWidget.routePath,builder: (context, params) => const PasaporteSaludPageWidget()),
    FFRoute(name: HistorialMedicoPageWidget.routeName,path: HistorialMedicoPageWidget.routePath,builder: (context, params) => const HistorialMedicoPageWidget()),
    FFRoute(name: NotificacionesPageWidget.routeName,path: NotificacionesPageWidget.routePath,builder: (context, params) => const NotificacionesPageWidget()),
    FFRoute(name: StatsPageWidget.routeName,         path: StatsPageWidget.routePath,         builder: (context, params) => const StatsPageWidget()),
    FFRoute(name: MapaVetsPageWidget.routeName,      path: MapaVetsPageWidget.routePath,      builder: (context, params) => const MapaVetsPageWidget()),
  ].map((r) => r.toRoute(appStateNotifier)).toList(),
);

extension NavParamExtensions on Map<String, String?> {
  Map<String, String> get withoutNulls => Map.fromEntries(
    entries.where((e) => e.value != null).map((e) => MapEntry(e.key, e.value!)));
}

extension NavigationExtensions on BuildContext {
  void safePop() {
    if (canPop()) pop();
    else go('/');
  }
}

extension GoRouterExt on GoRouter {
  AppStateNotifier get appState =>
      (routerDelegate as RouterDelegate<RouteMatchList>).currentConfiguration
          .last.route.name == null
          ? AppStateNotifier.instance
          : AppStateNotifier.instance;
}

class FFParameters {
  FFParameters(this.state, [this.asyncParams = const {}]);
  final GoRouterState state;
  final Map<String, Future<dynamic> Function(String)> asyncParams;
  Map<String, dynamic> futureParamValues = {};
  bool get isEmpty => state.pathParameters.isEmpty && state.uri.queryParameters.isEmpty;
  bool isAsyncParam(MapEntry<String, dynamic> param) =>
      asyncParams.containsKey(param.key) && param.value is String;
  bool get hasFutures => state.pathParameters.entries.any(isAsyncParam) ||
      state.uri.queryParameters.entries.any(isAsyncParam);
  Future<bool> completeFutures() => Future.wait(
    state.pathParameters.entries.where(isAsyncParam).map((param) {
      final completer = asyncParams[param.key]!;
      return completer(param.value as String).then((value) {
        futureParamValues[param.key] = value;
        return true;
      });
    }),
  ).onError((_, __) => [false]).then((v) => v.every((e) => e));

  dynamic getParam<T>(String paramName, ParamType type, {bool isList = false, List<String>? collectionNamePath}) {
    if (futureParamValues.containsKey(paramName)) return futureParamValues[paramName];
    if (!state.pathParameters.containsKey(paramName) && !state.uri.queryParameters.containsKey(paramName)) return null;
    final param = state.pathParameters[paramName] ?? state.uri.queryParameters[paramName];
    if (param == null) return null;
    return deserializeParam<T>(param, type, isList, collectionNamePath: collectionNamePath);
  }
}

class FFRoute {
  const FFRoute({required this.name, required this.path, required this.builder, this.requireAuth = false, this.asyncParams = const {}, this.routes = const []});
  final String name;
  final String path;
  final bool requireAuth;
  final Map<String, Future<dynamic> Function(String)> asyncParams;
  final Widget Function(BuildContext, FFParameters) builder;
  final List<GoRoute> routes;

  GoRoute toRoute(AppStateNotifier appStateNotifier) => GoRoute(
    name: name, path: path,
    redirect: (context, state) => null,
    pageBuilder: (context, state) {
      fixStatusBarOniOS16AndBelow(context);
      final ffParams = FFParameters(state, asyncParams);
      final page = ffParams.hasFutures
          ? FutureBuilder(future: ffParams.completeFutures(), builder: (context, _) => builder(context, ffParams))
          : builder(context, ffParams);
      final child = page;
      final transitionInfo = state.extra != null && state.extra is Map<String, dynamic>
          && (state.extra! as Map<String, dynamic>).containsKey(kTransitionInfoKey)
              ? (state.extra! as Map<String, dynamic>)[kTransitionInfoKey] as TransitionInfo
              : TransitionInfo.appDefault();
      return transitionInfo.hasTransition
          ? CustomTransitionPage(
              key: state.pageKey, child: child,
              transitionDuration: transitionInfo.duration,
              transitionsBuilder: (context, animation, secondaryAnimation, child) =>
                  PageTransition(type: transitionInfo.transitionType, duration: transitionInfo.duration,
                    reverseDuration: transitionInfo.duration, alignment: transitionInfo.alignment, child: child)
                    .buildTransitions(context, animation, secondaryAnimation, child))
          : MaterialPage(key: state.pageKey, child: child);
    },
    routes: routes,
  );
}

class TransitionInfo {
  const TransitionInfo({required this.hasTransition, this.transitionType = PageTransitionType.fade, this.duration = const Duration(milliseconds: 300), this.alignment});
  final bool hasTransition;
  final PageTransitionType transitionType;
  final Duration duration;
  final Alignment? alignment;
  static TransitionInfo appDefault() => const TransitionInfo(hasTransition: false);
}

void fixStatusBarOniOS16AndBelow(BuildContext context) {}
